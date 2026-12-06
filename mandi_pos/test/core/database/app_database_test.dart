import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mandi_pos/core/database/app_database.dart';
import 'package:mandi_pos/core/utils/mandi_math.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('UUIDv7 generator produces valid version-7 time-ordered IDs', () async {
    final id1 = generateUuidV7();
    await Future<void>.delayed(const Duration(milliseconds: 2));
    final id2 = generateUuidV7();

    expect(id1.length, 36);
    expect(id1[14], '7'); // UUID version nibble is 7
    expect(id2[14], '7');
    expect(id1.compareTo(id2), lessThan(0));
  });

  test('watchPartyBalances reactively updates on ledger inserts', () async {
    final partyId = generateUuidV7();
    await db.into(db.parties).insert(
          PartiesCompanion.insert(
            id: Value(partyId),
            name: 'Haji Akram Traders',
            partyType: const Value('buyer'),
            openingBalancePaisa: const Value(100000), // Rs. 1,000 opening
          ),
        );

    final emitted = <List<PartyBalanceSummary>>[];
    final sub = db.watchPartyBalances().listen(emitted.add);

    await pumpEventQueue();
    expect(emitted.last, hasLength(1));
    expect(emitted.last.first.partyId, partyId);
    expect(emitted.last.first.currentBalancePaisa, 100000);

    // Sale debit: Rs. 5,000
    await db.into(db.ledgerEntries).insert(
          LedgerEntriesCompanion.insert(
            partyId: partyId,
            entryType: 'sale_debit',
            debitPaisa: const Value(500000),
            description: const Value('Wheat sale #1'),
          ),
        );
    await pumpEventQueue();
    expect(emitted.last.first.currentBalancePaisa, 600000);

    // Cash receipt credit: Rs. 2,500
    await db.into(db.ledgerEntries).insert(
          LedgerEntriesCompanion.insert(
            partyId: partyId,
            entryType: 'receipt_credit',
            creditPaisa: const Value(250000),
            paymentMethod: const Value('cash'),
          ),
        );
    await pumpEventQueue();
    expect(emitted.last.first.totalDebitPaisa, 500000);
    expect(emitted.last.first.totalCreditPaisa, 250000);
    expect(emitted.last.first.currentBalancePaisa, 350000);
    expect(emitted.last.first.isReceivable, isTrue);

    await sub.cancel();
  });

  test('watchGodownStock reactively updates on inward and outward movements',
      () async {
    final godownId = generateUuidV7();
    final commodityId = generateUuidV7();

    await db.into(db.godowns).insert(
          GodownsCompanion.insert(
            id: Value(godownId),
            name: 'Main Godown A',
            code: const Value('GD-A'),
          ),
        );
    await db.into(db.commodities).insert(
          CommoditiesCompanion.insert(
            id: Value(commodityId),
            name: 'Wheat (Gandum)',
            defaultGramsPerMun: const Value(MandiMath.defaultGramsPerMun),
            defaultGramsPerBori: const Value(100000), // 100 Kg bori
          ),
        );

    final emitted = <List<GodownStockSummary>>[];
    final sub = db.watchGodownStock(godownId: godownId).listen(emitted.add);

    await pumpEventQueue();
    expect(emitted.last, isEmpty);

    // Purchase inward: 10 bori = 1,000 Kg (25 Mun)
    await db.into(db.stockMovements).insert(
          StockMovementsCompanion.insert(
            godownId: godownId,
            commodityId: commodityId,
            movementType: 'purchase_in',
            boriDelta: const Value(10),
            weightGramsDelta: 1000000,
            ratePerMunPaisa: const Value(390000),
          ),
        );
    await pumpEventQueue();

    expect(emitted.last, hasLength(1));
    expect(emitted.last.first.totalBori, 10);
    expect(emitted.last.first.totalWeightGrams, 1000000);
    expect(emitted.last.first.munWeight.mun, 25);
    expect(emitted.last.first.munWeight.remainderGrams, 0);

    // Sale outward: 3 bori + 20 Kg = 320,000 g
    await db.into(db.stockMovements).insert(
          StockMovementsCompanion.insert(
            godownId: godownId,
            commodityId: commodityId,
            movementType: 'sale_out',
            boriDelta: const Value(-3),
            weightGramsDelta: -320000,
          ),
        );
    await pumpEventQueue();

    expect(emitted.last.first.totalBori, 7);
    expect(emitted.last.first.totalWeightGrams, 680000); // 680 Kg = 17 Mun
    expect(emitted.last.first.munWeight.mun, 17);

    await sub.cancel();
  });
}

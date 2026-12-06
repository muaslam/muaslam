import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mandi_pos/core/database/app_database.dart';
import 'package:mandi_pos/core/database/database_providers.dart';
import 'package:mandi_pos/features/master_data/providers/master_data_providers.dart';
import 'package:mandi_pos/features/pos_billing/presentation/pos_billing_screen.dart';
import 'package:mandi_pos/features/pos_billing/providers/pos_billing_providers.dart';

void main() {
  late AppDatabase db;
  late MasterDataController master;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    master = MasterDataController(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<
      ({
        Godown godown,
        ProductWithPackings product,
        Party party,
      })> seedPosFixtures() async {
    final godownId = await master.saveGodown(name: 'Godown A', code: 'G-A');
    final productId = await master.saveProductWithPackings(
      name: 'Wheat (Gandum)',
      urduName: 'گندم',
      defaultRatePerMunPaisa: 400000, // Rs. 4,000 / 40kg Mun
      defaultCommissionBps: 200, // 2.00% Arhat
      packings: PackingDraft.standardMandiPresets(),
    );
    final partyId = await master.saveParty(
      name: 'Bismillah Traders',
      urduName: 'بسم اللہ ٹریڈرز',
      partyType: MandiPartyType.customer.dbValue,
      openingBalancePaisa: 100000, // Rs. 1,000 opening receivable
    );

    // Seed 20 boris (2,000 kg) opening stock in Godown A
    await db.into(db.stockMovements).insert(
          StockMovementsCompanion.insert(
            godownId: godownId,
            commodityId: productId,
            movementType: 'opening',
            boriDelta: const Value(20),
            weightGramsDelta: 2000000,
          ),
        );

    final godown = await (db.select(db.godowns)
          ..where((g) => g.id.equals(godownId)))
        .getSingle();
    final commodity = await (db.select(db.commodities)
          ..where((c) => c.id.equals(productId)))
        .getSingle();
    final packings = await (db.select(db.productPackings)
          ..where((p) => p.commodityId.equals(productId)))
        .get();
    final party = await (db.select(db.parties)
          ..where((p) => p.id.equals(partyId)))
        .getSingle();

    return (
      godown: godown,
      product: ProductWithPackings(product: commodity, packings: packings),
      party: party,
    );
  }

  group('PosBillingController Atomic Transactions', () {
    test(
        'Wholesale sale updates invoices, stock_movements, khata_entries, and bardana_movements atomically',
        () async {
      final seeded = await seedPosFixtures();
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final controller = container.read(posBillingControllerProvider.notifier);
      final bori100 = seeded.product.packings
          .firstWhere((p) => p.unitName == '100kg Bori');

      controller
        ..setMode(PosBillingMode.wholesale)
        ..setTransactionType(PosTransactionType.sale)
        ..setParty(seeded.party.id)
        ..setGodown(seeded.godown.id)
        ..addWholesaleLine(
          productWithPackings: seeded.product,
          packing: bori100,
          godown: seeded.godown,
          boriCount: 4,
          grossWeightGrams: 404000, // 404 Kg gross
          kaatTareGrams: 4000, // 4 Kg Kaat tare -> 400 Kg net = 10 Mun
          ratePerMunPaisa: 400000, // Rs. 4,000 / Mun => Subtotal = Rs. 40,000
        )
        ..setMazdooriPaisa(20000) // Rs. 200
        ..setKirayaPaisa(50000) // Rs. 500
        ..setDiscountPaisa(10000) // Rs. 100
        ..setPaidPaisa(1500000); // Rs. 15,000 paid cash now

      final bill = container.read(posBillingControllerProvider);
      // Subtotal: 4,000,000 paisa (Rs. 40,000)
      // Arhat (2% auto-filled from product): 80,000 paisa (Rs. 800)
      // + Mazdoori 20,000 + Kiraya 50,000 - Discount 10,000 = 4,140,000 paisa (Rs. 41,400)
      expect(bill.subtotalPaisa, 4000000);
      expect(bill.arhatCommissionPaisa, 80000);
      expect(bill.netTotalPaisa, 4140000);

      final posted = await controller.postInvoice();
      expect(posted.netTotalPaisa, 4140000);
      expect(posted.invoiceNumber, startsWith('WSL-'));

      // Verify all 5 tables updated atomically
      final invoices = await db.select(db.invoices).get();
      final items = await db.select(db.invoiceItems).get();
      final movements = await db.select(db.stockMovements).get();
      final khata = await db.select(db.khataEntries).get();
      final bardana = await db.select(db.bardanaMovements).get();

      expect(invoices, hasLength(1));
      expect(invoices.first.netTotalPaisa, 4140000);
      expect(items, hasLength(1));
      expect(items.first.kaatTareGrams, 4000);
      expect(items.first.netWeightGrams, 400000);

      // Stock: 20 boris (2,000kg) - 4 boris (400kg) = 16 boris (1,600kg)
      expect(movements, hasLength(2));
      final godownStock = await db
          .watchGodownStockItem(
            godownId: seeded.godown.id,
            commodityId: seeded.product.product.id,
          )
          .first;
      expect(godownStock?.totalBori, 16);
      expect(godownStock?.totalWeightGrams, 1600000);

      // Khata: opening Rs. 1,000 + sale debit Rs. 41,400 - receipt Rs. 15,000 = Rs. 27,400 (2,740,000 paisa)
      expect(khata, hasLength(2));
      final partyBalance =
          await db.watchPartyBalance(seeded.party.id).first;
      expect(partyBalance?.currentBalancePaisa, 2740000);

      // Bardana: 4 bags issued outward (-4)
      expect(bardana, hasLength(1));
      expect(bardana.first.quantityDelta, -4);
      expect(bardana.first.bardanaType, '100kg Bori');
    });

    test('Retail mode handles fractional Kg/Packet billing cleanly', () async {
      final seeded = await seedPosFixtures();
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final controller = container.read(posBillingControllerProvider.notifier);
      final retail1Kg = seeded.product.packings
          .firstWhere((p) => p.unitName == '1kg Retail');

      controller
        ..setMode(PosBillingMode.retail)
        ..setParty(seeded.party.id)
        ..setGodown(seeded.godown.id)
        ..addRetailLine(
          productWithPackings: seeded.product,
          packing: retail1Kg,
          godown: seeded.godown,
          quantityMilli: 2500, // 2.5 Kg
          ratePerUnitPaisa: 12000, // Rs. 120 / Kg => Rs. 300.00 (30,000 paisa)
        )
        ..payFullCash();

      final bill = container.read(posBillingControllerProvider);
      expect(bill.netTotalPaisa, 30000);
      expect(bill.paidPaisa, 30000);

      final posted = await controller.postInvoice();
      expect(posted.invoiceNumber, startsWith('RTL-'));

      final godownStock = await db
          .watchGodownStockItem(
            godownId: seeded.godown.id,
            commodityId: seeded.product.product.id,
          )
          .first;
      expect(godownStock?.totalWeightGrams, 1997500);
    });

    test('Wholesale purchase deducts charges from farmer net payable and adds stock & bardana',
        () async {
      final seeded = await seedPosFixtures();
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final controller = container.read(posBillingControllerProvider.notifier);
      final katta50 = seeded.product.packings
          .firstWhere((p) => p.unitName == '50kg Katta');

      controller
        ..setMode(PosBillingMode.wholesale)
        ..setTransactionType(PosTransactionType.purchase)
        ..setParty(seeded.party.id)
        ..setGodown(seeded.godown.id)
        ..addWholesaleLine(
          productWithPackings: seeded.product,
          packing: katta50,
          godown: seeded.godown,
          boriCount: 8,
          grossWeightGrams: 400000,
          kaatTareGrams: 0,
          ratePerMunPaisa: 300000, // 10 Mun * Rs. 3,000 = Rs. 30,000
        )
        ..setArhatBps(200) // 2% = Rs. 600
        ..setMazdooriPaisa(20000); // Rs. 200
      // Net payable to farmer: 30,000 - 600 - 200 = Rs. 29,200 (2,920,000 paisa)

      final posted = await controller.postInvoice();
      expect(posted.invoiceNumber, startsWith('PUR-'));
      expect(posted.netTotalPaisa, 2920000);

      final bardana = await db.select(db.bardanaMovements).get();
      expect(bardana.single.quantityDelta, 8);
      expect(bardana.single.movementType, 'purchase_in');
    });
  });

  group('PosBillingScreen Responsive Widget Tests', () {
    testWidgets('renders desktop split-pane and adds a line item',
        (tester) async {
      final seeded = await tester.runAsync(seedPosFixtures);
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const MaterialApp(
            home: Scaffold(body: PosBillingScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Wholesale Bill Summary'), findsOneWidget);
      expect(find.textContaining('Shortcuts:'), findsOneWidget);
      expect(find.text(seeded!.product.product.name), findsOneWidget);

      await tester.tap(find.text(seeded.product.product.name));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add Line'));
      await tester.pumpAndSettle();

      expect(find.text('Bill Items (1)'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });

    testWidgets('renders mobile sticky checkout bar below 960px',
        (tester) async {
      await tester.runAsync(seedPosFixtures);
      tester.view.physicalSize = const Size(420, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const MaterialApp(
            home: Scaffold(body: PosBillingScreen()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Checkout'), findsOneWidget);
      expect(find.text('Wholesale Bill Summary'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });
}

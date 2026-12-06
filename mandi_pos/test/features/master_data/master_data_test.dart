import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mandi_pos/core/database/app_database.dart';
import 'package:mandi_pos/core/database/database_providers.dart';
import 'package:mandi_pos/core/utils/mandi_math.dart';
import 'package:mandi_pos/features/master_data/presentation/master_data_shell.dart';
import 'package:mandi_pos/features/master_data/providers/master_data_providers.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('MasterDataController & Riverpod Providers', () {
    test('saves and searches Godowns reactively', () async {
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(godownsStreamProvider, (_, _) {});
      addTearDown(sub.close);

      final controller = container.read(masterDataControllerProvider);
      await controller.saveGodown(
        name: 'Main Shed A',
        code: 'GD-01',
        location: 'Gate 1',
        capacityGrams: MandiMath.munKgToGrams(mun: 500),
      );
      await controller.saveGodown(
        name: 'East Store B',
        code: 'GD-02',
        location: 'Gate 3',
        isActive: false,
      );

      await pumpEventQueue();
      var godowns = container.read(godownsStreamProvider).valueOrNull ?? [];
      expect(godowns, hasLength(2));

      container.read(godownActiveOnlyProvider.notifier).state = true;
      await pumpEventQueue();
      godowns = container.read(godownsStreamProvider).valueOrNull ?? [];
      expect(godowns, hasLength(1));
      expect(godowns.first.name, 'Main Shed A');

      container.read(godownActiveOnlyProvider.notifier).state = false;
      container.read(godownSearchQueryProvider.notifier).state = 'East';
      await pumpEventQueue();
      godowns = container.read(godownsStreamProvider).valueOrNull ?? [];
      expect(godowns, hasLength(1));
      expect(godowns.first.code, 'GD-02');
    });

    test('saves Products with Urdu + English names and multi-unit packings',
        () async {
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(productsWithPackingsStreamProvider, (_, _) {});
      addTearDown(sub.close);

      final controller = container.read(masterDataControllerProvider);
      final productId = await controller.saveProductWithPackings(
        name: 'Super Basmati Rice',
        urduName: 'سپر باسمتی چاول',
        sku: 'RICE-01',
        defaultRatePerMunPaisa: 800000, // Rs. 8,000 per 40kg Mun (= Rs. 200/kg)
        defaultCommissionBps: 200,
        packings: PackingDraft.standardMandiPresets(),
      );

      await pumpEventQueue();
      final items =
          container.read(productsWithPackingsStreamProvider).valueOrNull ?? [];
      expect(items, hasLength(1));

      final rice = items.first;
      expect(rice.product.id, productId);
      expect(rice.product.urduName, 'سپر باسمتی چاول');
      expect(rice.packings, hasLength(4));
      expect(
        rice.packings.map((p) => p.unitName),
        containsAll(<String>[
          '100kg Bori',
          '50kg Katta',
          '40kg Mun',
          '1kg Retail',
        ]),
      );

      // Proportional rate derivation: 100kg Bori at Rs. 8,000/40kg = Rs. 20,000
      final bori100 =
          rice.packings.firstWhere((p) => p.unitName == '100kg Bori');
      expect(rice.effectiveRatePaisa(bori100), 2000000);
      final retail1 =
          rice.packings.firstWhere((p) => p.unitName == '1kg Retail');
      expect(rice.effectiveRatePaisa(retail1), 20000);
    });

    test('filters Parties by customer, farmer, mill and computes balances',
        () async {
      final container = ProviderContainer(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(filteredPartyBalancesProvider, (_, _) {});
      addTearDown(sub.close);

      final controller = container.read(masterDataControllerProvider);
      final customerId = await controller.saveParty(
        name: 'Bilal Traders',
        urduName: 'بلال ٹریڈرز',
        partyType: MandiPartyType.customer.dbValue,
        openingBalancePaisa: 150000, // Rs. 1,500 receivable
      );
      await controller.saveParty(
        name: 'Chaudhary Nawaz',
        urduName: 'چوہدری نواز',
        partyType: MandiPartyType.farmer.dbValue,
        openingBalancePaisa: -250000, // Rs. 2,500 payable
      );
      await controller.saveParty(
        name: 'Al-Noor Flour Mill',
        urduName: 'النور فلور مل',
        partyType: MandiPartyType.mill.dbValue,
      );

      await pumpEventQueue();
      expect(
        container.read(filteredPartyBalancesProvider).valueOrNull,
        hasLength(3),
      );

      container.read(partyTypeFilterProvider.notifier).state = 'farmer';
      await pumpEventQueue();
      final farmers =
          container.read(filteredPartyBalancesProvider).valueOrNull ?? [];
      expect(farmers, hasLength(1));
      expect(farmers.first.partyName, 'Chaudhary Nawaz');
      expect(farmers.first.isPayable, isTrue);

      container.read(partyTypeFilterProvider.notifier).state = 'mill';
      await pumpEventQueue();
      final mills =
          container.read(filteredPartyBalancesProvider).valueOrNull ?? [];
      expect(mills, hasLength(1));
      expect(mills.first.partyName, 'Al-Noor Flour Mill');

      // Deletion guard when ledger references party
      await db.into(db.ledgerEntries).insert(
            LedgerEntriesCompanion.insert(
              partyId: customerId,
              entryType: 'sale_debit',
              debitPaisa: const Value(50000),
            ),
          );
      await expectLater(
        controller.deletePartyIfUnused(customerId),
        throwsStateError,
      );
    });
  });

  group('MasterDataShell Widget Tests', () {
    testWidgets('switches between Godowns, Products, and Parties tabs',
        (tester) async {
      final controller = MasterDataController(db);
      await controller.saveGodown(name: 'Shed Alpha', code: 'SA-1');
      await controller.saveProductWithPackings(
        name: 'Wheat',
        urduName: 'گندم',
        defaultRatePerMunPaisa: 390000,
        packings: PackingDraft.standardMandiPresets(),
      );
      await controller.saveParty(
        name: 'Sadiq Flour Mill',
        urduName: 'صادق فلور مل',
        partyType: MandiPartyType.mill.dbValue,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [appDatabaseProvider.overrideWithValue(db)],
          child: const MaterialApp(home: MasterDataShell()),
        ),
      );
      await tester.pumpAndSettle();

      // Default tab: Godowns
      expect(find.text('Shed Alpha'), findsOneWidget);

      // Navigate to Products tab
      await tester.tap(find.text('Products'));
      await tester.pumpAndSettle();
      expect(find.text('Wheat'), findsOneWidget);
      expect(find.text('گندم'), findsOneWidget);
      expect(find.textContaining('100kg Bori'), findsOneWidget);
      expect(find.textContaining('50kg Katta'), findsOneWidget);

      // Navigate to Parties tab
      await tester.tap(find.text('Parties'));
      await tester.pumpAndSettle();
      expect(find.text('Sadiq Flour Mill'), findsOneWidget);

      // Flush Drift StreamQueryStore zero-duration cleanup timers on unmount.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });
}

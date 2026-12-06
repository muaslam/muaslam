import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meta/meta.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/mandi_math.dart';

/// Canonical party categories in Mandi POS.
enum MandiPartyType {
  customer(
    dbValue: 'customer',
    englishLabel: 'Customer',
    urduLabel: 'خریدار',
  ),
  farmer(
    dbValue: 'farmer',
    englishLabel: 'Farmer',
    urduLabel: 'زمیندار / کاشتکار',
  ),
  mill(
    dbValue: 'mill',
    englishLabel: 'Mill',
    urduLabel: 'مل / فیکٹری',
  ),
  broker(
    dbValue: 'broker',
    englishLabel: 'Broker / Arhti',
    urduLabel: 'آڑھتی / بروکر',
  );

  const MandiPartyType({
    required this.dbValue,
    required this.englishLabel,
    required this.urduLabel,
  });

  final String dbValue;
  final String englishLabel;
  final String urduLabel;

  static MandiPartyType fromDb(String value) {
    switch (value.toLowerCase()) {
      case 'customer':
      case 'buyer':
        return MandiPartyType.customer;
      case 'farmer':
        return MandiPartyType.farmer;
      case 'mill':
      case 'supplier':
        return MandiPartyType.mill;
      case 'broker':
        return MandiPartyType.broker;
      default:
        return MandiPartyType.customer;
    }
  }
}

/// Editable packing unit model used by the Product form and [MasterDataController].
@immutable
class PackingDraft {
  const PackingDraft({
    this.id,
    required this.unitName,
    this.urduUnitName,
    this.unitCode = 'custom',
    required this.weightGrams,
    this.tareGrams = 0,
    this.ratePaisa = 0,
    this.isDefault = false,
    this.sortOrder = 0,
  });

  factory PackingDraft.fromPacking(ProductPacking packing) {
    return PackingDraft(
      id: packing.id,
      unitName: packing.unitName,
      urduUnitName: packing.urduUnitName,
      unitCode: packing.unitCode,
      weightGrams: packing.weightGrams,
      tareGrams: packing.tareGrams,
      ratePaisa: packing.ratePaisa,
      isDefault: packing.isDefault,
      sortOrder: packing.sortOrder,
    );
  }

  factory PackingDraft.bori100kg({bool isDefault = true, int sortOrder = 0}) {
    return PackingDraft(
      unitName: '100kg Bori',
      urduUnitName: 'بوری 100 کلو',
      unitCode: 'bori',
      weightGrams: 100000,
      isDefault: isDefault,
      sortOrder: sortOrder,
    );
  }

  factory PackingDraft.katta50kg({bool isDefault = false, int sortOrder = 1}) {
    return PackingDraft(
      unitName: '50kg Katta',
      urduUnitName: 'کٹہ 50 کلو',
      unitCode: 'katta',
      weightGrams: 50000,
      isDefault: isDefault,
      sortOrder: sortOrder,
    );
  }

  factory PackingDraft.mun40kg({bool isDefault = false, int sortOrder = 2}) {
    return PackingDraft(
      unitName: '40kg Mun',
      urduUnitName: 'من 40 کلو',
      unitCode: 'mun',
      weightGrams: MandiMath.defaultGramsPerMun,
      isDefault: isDefault,
      sortOrder: sortOrder,
    );
  }

  factory PackingDraft.retail1kg({bool isDefault = false, int sortOrder = 3}) {
    return PackingDraft(
      unitName: '1kg Retail',
      urduUnitName: 'کلو 1',
      unitCode: 'kg',
      weightGrams: MandiMath.gramsPerKg,
      isDefault: isDefault,
      sortOrder: sortOrder,
    );
  }

  /// Standard Mandi packing presets: 100kg Bori, 50kg Katta, 40kg Mun, 1kg Retail.
  static List<PackingDraft> standardMandiPresets() => [
        PackingDraft.bori100kg(),
        PackingDraft.katta50kg(),
        PackingDraft.mun40kg(),
        PackingDraft.retail1kg(),
      ];

  final String? id;
  final String unitName;
  final String? urduUnitName;
  final String unitCode;
  final int weightGrams;
  final int tareGrams;
  final int ratePaisa;
  final bool isDefault;
  final int sortOrder;

  PackingDraft copyWith({
    String? id,
    String? unitName,
    String? urduUnitName,
    String? unitCode,
    int? weightGrams,
    int? tareGrams,
    int? ratePaisa,
    bool? isDefault,
    int? sortOrder,
  }) {
    return PackingDraft(
      id: id ?? this.id,
      unitName: unitName ?? this.unitName,
      urduUnitName: urduUnitName ?? this.urduUnitName,
      unitCode: unitCode ?? this.unitCode,
      weightGrams: weightGrams ?? this.weightGrams,
      tareGrams: tareGrams ?? this.tareGrams,
      ratePaisa: ratePaisa ?? this.ratePaisa,
      isDefault: isDefault ?? this.isDefault,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

// =============================================================================
// Filter & Search State Providers
// =============================================================================

final godownSearchQueryProvider = StateProvider.autoDispose<String>((ref) => '');
final godownActiveOnlyProvider = StateProvider.autoDispose<bool>((ref) => false);

final productSearchQueryProvider =
    StateProvider.autoDispose<String>((ref) => '');
final productActiveOnlyProvider =
    StateProvider.autoDispose<bool>((ref) => false);

final partySearchQueryProvider = StateProvider.autoDispose<String>((ref) => '');
final partyTypeFilterProvider =
    StateProvider.autoDispose<String?>((ref) => null);
final partyActiveOnlyProvider = StateProvider.autoDispose<bool>((ref) => false);

// =============================================================================
// Reactive Stream Providers
// =============================================================================

/// Live list of Godowns filtered by [godownActiveOnlyProvider] and
/// [godownSearchQueryProvider].
final godownsStreamProvider =
    StreamProvider.autoDispose<List<Godown>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final activeOnly = ref.watch(godownActiveOnlyProvider);
  final search = ref.watch(godownSearchQueryProvider);
  return db.watchGodowns(activeOnly: activeOnly, searchQuery: search);
});

/// Live list of Products (Commodities) with their multi-unit [ProductPackings].
final productsWithPackingsStreamProvider =
    StreamProvider.autoDispose<List<ProductWithPackings>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final activeOnly = ref.watch(productActiveOnlyProvider);
  final search = ref.watch(productSearchQueryProvider);
  return db.watchProductsWithPackings(
    activeOnly: activeOnly,
    searchQuery: search,
  );
});

/// Live list of Parties filtered by [partyTypeFilterProvider],
/// [partyActiveOnlyProvider], and [partySearchQueryProvider].
final partiesStreamProvider = StreamProvider.autoDispose<List<Party>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final partyType = ref.watch(partyTypeFilterProvider);
  final activeOnly = ref.watch(partyActiveOnlyProvider);
  final search = ref.watch(partySearchQueryProvider);
  return db.watchParties(
    partyType: partyType,
    activeOnly: activeOnly,
    searchQuery: search,
  );
});

/// Live list of Party Balances joined with LedgerEntries and filtered by
/// the Parties screen filters.
final filteredPartyBalancesProvider =
    StreamProvider.autoDispose<List<PartyBalanceSummary>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final partyType = ref.watch(partyTypeFilterProvider);
  final activeOnly = ref.watch(partyActiveOnlyProvider);
  final search = ref.watch(partySearchQueryProvider);
  return db.watchPartyBalances(
    partyType: partyType,
    activeOnly: activeOnly,
    searchQuery: search,
  );
});

// =============================================================================
// Master Data Mutations Controller
// =============================================================================

final masterDataControllerProvider = Provider<MasterDataController>((ref) {
  return MasterDataController(ref.watch(appDatabaseProvider));
});

/// Handles transactional CRUD operations for Godowns, Products + Packings,
/// and Parties backed by [AppDatabase].
class MasterDataController {
  MasterDataController(this._db);

  final AppDatabase _db;

  // ---------------------------------------------------------------------------
  // Godowns
  // ---------------------------------------------------------------------------

  Future<String> saveGodown({
    String? id,
    required String name,
    String? code,
    String? location,
    int? capacityGrams,
    bool isActive = true,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Godown name is required');
    }
    final now = DateTime.now();
    final normalizedCode = _emptyToNull(code);
    final normalizedLocation = _emptyToNull(location);

    if (id == null) {
      final newId = generateUuidV7();
      await _db.into(_db.godowns).insert(
            GodownsCompanion.insert(
              id: Value(newId),
              name: trimmedName,
              code: Value(normalizedCode),
              location: Value(normalizedLocation),
              capacityGrams: Value(capacityGrams),
              isActive: Value(isActive),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      return newId;
    }

    await (_db.update(_db.godowns)..where((g) => g.id.equals(id))).write(
      GodownsCompanion(
        name: Value(trimmedName),
        code: Value(normalizedCode),
        location: Value(normalizedLocation),
        capacityGrams: Value(capacityGrams),
        isActive: Value(isActive),
        updatedAt: Value(now),
      ),
    );
    return id;
  }

  Future<void> setGodownActive({
    required String id,
    required bool isActive,
  }) async {
    await (_db.update(_db.godowns)..where((g) => g.id.equals(id))).write(
      GodownsCompanion(
        isActive: Value(isActive),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteGodownIfUnused(String id) async {
    await _db.transaction(() async {
      final hasMovements = await (_db.select(_db.stockMovements)
            ..where((s) => s.godownId.equals(id))
            ..limit(1))
          .get();
      if (hasMovements.isNotEmpty) {
        throw StateError(
          'Godown has stock movement history. Deactivate it instead.',
        );
      }

      final hasVouchers = await (_db.select(_db.vouchers)
            ..where((v) => v.godownId.equals(id))
            ..limit(1))
          .get();
      if (hasVouchers.isNotEmpty) {
        throw StateError(
          'Godown is linked to vouchers. Deactivate it instead.',
        );
      }

      await (_db.delete(_db.godowns)..where((g) => g.id.equals(id))).go();
    });
  }

  // ---------------------------------------------------------------------------
  // Products & Multi-Unit Packings
  // ---------------------------------------------------------------------------

  Future<String> saveProductWithPackings({
    String? id,
    required String name,
    String? urduName,
    String? sku,
    int defaultGramsPerMun = MandiMath.defaultGramsPerMun,
    int defaultGramsPerBori = MandiMath.defaultGramsPerBori,
    int defaultTareGramsPerBori = 0,
    int defaultCommissionBps = 0,
    int defaultRatePerMunPaisa = 0,
    bool isActive = true,
    required List<PackingDraft> packings,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Product name is required');
    }
    if (defaultGramsPerMun <= 0) {
      throw ArgumentError.value(
        defaultGramsPerMun,
        'defaultGramsPerMun',
        'Grams per Mun must be > 0',
      );
    }

    final normalizedPackings = _normalizePackings(packings);
    final defaultBag = normalizedPackings
        .where((p) => p.isDefault)
        .firstOrNull;
    final resolvedBoriGrams =
        defaultBag?.weightGrams ?? defaultGramsPerBori;
    final resolvedBoriTare =
        defaultBag?.tareGrams ?? defaultTareGramsPerBori;

    final now = DateTime.now();
    final commodityId = id ?? generateUuidV7();

    await _db.transaction(() async {
      if (id == null) {
        await _db.into(_db.commodities).insert(
              CommoditiesCompanion.insert(
                id: Value(commodityId),
                name: trimmedName,
                urduName: Value(_emptyToNull(urduName)),
                sku: Value(_emptyToNull(sku)),
                defaultGramsPerMun: Value(defaultGramsPerMun),
                defaultGramsPerBori: Value(resolvedBoriGrams),
                defaultTareGramsPerBori: Value(resolvedBoriTare),
                defaultCommissionBps: Value(defaultCommissionBps),
                defaultRatePerMunPaisa: Value(defaultRatePerMunPaisa),
                isActive: Value(isActive),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
            );
      } else {
        await (_db.update(_db.commodities)..where((c) => c.id.equals(id)))
            .write(
          CommoditiesCompanion(
            name: Value(trimmedName),
            urduName: Value(_emptyToNull(urduName)),
            sku: Value(_emptyToNull(sku)),
            defaultGramsPerMun: Value(defaultGramsPerMun),
            defaultGramsPerBori: Value(resolvedBoriGrams),
            defaultTareGramsPerBori: Value(resolvedBoriTare),
            defaultCommissionBps: Value(defaultCommissionBps),
            defaultRatePerMunPaisa: Value(defaultRatePerMunPaisa),
            isActive: Value(isActive),
            updatedAt: Value(now),
          ),
        );
      }

      // Replace existing packing definitions for this commodity atomically.
      await (_db.delete(_db.productPackings)
            ..where((p) => p.commodityId.equals(commodityId)))
          .go();

      for (var i = 0; i < normalizedPackings.length; i++) {
        final draft = normalizedPackings[i];
        await _db.into(_db.productPackings).insert(
              ProductPackingsCompanion.insert(
                id: Value(draft.id ?? generateUuidV7()),
                commodityId: commodityId,
                unitName: draft.unitName.trim(),
                urduUnitName: Value(_emptyToNull(draft.urduUnitName)),
                unitCode: Value(draft.unitCode),
                weightGrams: draft.weightGrams,
                tareGrams: Value(draft.tareGrams),
                ratePaisa: Value(draft.ratePaisa),
                isDefault: Value(draft.isDefault),
                sortOrder: Value(i),
                isActive: const Value(true),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
            );
      }
    });

    return commodityId;
  }

  Future<void> setProductActive({
    required String id,
    required bool isActive,
  }) async {
    await (_db.update(_db.commodities)..where((c) => c.id.equals(id))).write(
      CommoditiesCompanion(
        isActive: Value(isActive),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteProductIfUnused(String id) async {
    await _db.transaction(() async {
      final hasMovements = await (_db.select(_db.stockMovements)
            ..where((s) => s.commodityId.equals(id))
            ..limit(1))
          .get();
      if (hasMovements.isNotEmpty) {
        throw StateError(
          'Product has stock movements. Deactivate it instead.',
        );
      }

      final hasItems = await (_db.select(_db.voucherItems)
            ..where((v) => v.commodityId.equals(id))
            ..limit(1))
          .get();
      if (hasItems.isNotEmpty) {
        throw StateError(
          'Product is used in vouchers. Deactivate it instead.',
        );
      }

      await (_db.delete(_db.productPackings)
            ..where((p) => p.commodityId.equals(id)))
          .go();
      await (_db.delete(_db.commodities)..where((c) => c.id.equals(id))).go();
    });
  }

  // ---------------------------------------------------------------------------
  // Parties (Customers, Farmers, Mills, Brokers)
  // ---------------------------------------------------------------------------

  Future<String> saveParty({
    String? id,
    required String name,
    String? urduName,
    String? phone,
    String? address,
    String? city,
    required String partyType,
    int openingBalancePaisa = 0,
    int? creditLimitPaisa,
    bool isActive = true,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Party name is required');
    }
    final now = DateTime.now();

    if (id == null) {
      final newId = generateUuidV7();
      await _db.into(_db.parties).insert(
            PartiesCompanion.insert(
              id: Value(newId),
              name: trimmedName,
              urduName: Value(_emptyToNull(urduName)),
              phone: Value(_emptyToNull(phone)),
              address: Value(_emptyToNull(address)),
              city: Value(_emptyToNull(city)),
              partyType: Value(partyType),
              openingBalancePaisa: Value(openingBalancePaisa),
              creditLimitPaisa: Value(creditLimitPaisa),
              isActive: Value(isActive),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      return newId;
    }

    await (_db.update(_db.parties)..where((p) => p.id.equals(id))).write(
      PartiesCompanion(
        name: Value(trimmedName),
        urduName: Value(_emptyToNull(urduName)),
        phone: Value(_emptyToNull(phone)),
        address: Value(_emptyToNull(address)),
        city: Value(_emptyToNull(city)),
        partyType: Value(partyType),
        openingBalancePaisa: Value(openingBalancePaisa),
        creditLimitPaisa: Value(creditLimitPaisa),
        isActive: Value(isActive),
        updatedAt: Value(now),
      ),
    );
    return id;
  }

  Future<void> setPartyActive({
    required String id,
    required bool isActive,
  }) async {
    await (_db.update(_db.parties)..where((p) => p.id.equals(id))).write(
      PartiesCompanion(
        isActive: Value(isActive),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deletePartyIfUnused(String id) async {
    await _db.transaction(() async {
      final hasLedger = await (_db.select(_db.ledgerEntries)
            ..where((l) => l.partyId.equals(id))
            ..limit(1))
          .get();
      if (hasLedger.isNotEmpty) {
        throw StateError(
          'Party has khata ledger entries. Deactivate it instead.',
        );
      }

      final hasVouchers = await (_db.select(_db.vouchers)
            ..where((v) => v.partyId.equals(id))
            ..limit(1))
          .get();
      if (hasVouchers.isNotEmpty) {
        throw StateError(
          'Party has vouchers. Deactivate it instead.',
        );
      }

      final hasKhata = await (_db.select(_db.khataEntries)
            ..where((k) => k.partyId.equals(id))
            ..limit(1))
          .get();
      final hasInvoices = await (_db.select(_db.invoices)
            ..where((i) => i.partyId.equals(id))
            ..limit(1))
          .get();
      if (hasKhata.isNotEmpty || hasInvoices.isNotEmpty) {
        throw StateError(
          'Party has POS invoices or khata entries. Deactivate it instead.',
        );
      }

      await (_db.delete(_db.parties)..where((p) => p.id.equals(id))).go();
    });
  }

  List<PackingDraft> _normalizePackings(List<PackingDraft> input) {
    final valid = input
        .where((p) => p.unitName.trim().isNotEmpty && p.weightGrams > 0)
        .toList();
    if (valid.isEmpty) {
      return const [];
    }
    var hasDefault = valid.any((p) => p.isDefault);
    return [
      for (var i = 0; i < valid.length; i++)
        valid[i].copyWith(
          isDefault: hasDefault ? valid[i].isDefault : i == 0,
        ),
    ];
  }

  String? _emptyToNull(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

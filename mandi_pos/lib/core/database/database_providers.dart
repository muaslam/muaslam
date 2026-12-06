import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:powersync/powersync.dart' as ps;

import 'app_database.dart';

/// Holds the initialized [ps.PowerSyncDatabase] instance.
///
/// Must be overridden in `ProviderScope(overrides: [...])` at app startup.
final powerSyncDatabaseProvider = Provider<ps.PowerSyncDatabase>((ref) {
  throw UnimplementedError(
    'powerSyncDatabaseProvider must be overridden in ProviderScope.',
  );
});

/// Provides the Drift [AppDatabase] backed by [powerSyncDatabaseProvider].
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final powerSyncDb = ref.watch(powerSyncDatabaseProvider);
  final db = AppDatabase.fromPowerSync(powerSyncDb);
  ref.onDispose(db.close);
  return db;
});

/// Query filter for [partyBalancesProvider].
typedef PartyBalanceFilter = ({
  String? partyType,
  bool activeOnly,
  String? searchQuery,
});

/// Reactive stream of all party balances (defaulting to active parties).
final partyBalancesProvider = StreamProvider.autoDispose
    .family<List<PartyBalanceSummary>, PartyBalanceFilter>((ref, filter) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchPartyBalances(
    partyType: filter.partyType,
    activeOnly: filter.activeOnly,
    searchQuery: filter.searchQuery,
  );
});

/// Reactive stream of a single party's live balance by `partyId`.
final partyBalanceByIdProvider = StreamProvider.autoDispose
    .family<PartyBalanceSummary?, String>((ref, partyId) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchPartyBalance(partyId);
});

/// Reactive stream of chronological ledger entries for `partyId`.
final partyLedgerProvider =
    StreamProvider.autoDispose.family<List<LedgerEntry>, String>((ref, partyId) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchPartyLedger(partyId);
});

/// Query filter for [godownStockProvider].
typedef GodownStockFilter = ({
  String? godownId,
  String? commodityId,
  bool includeZeroStock,
});

/// Reactive stream of live godown stock grouped by `(godown, commodity)`.
final godownStockProvider = StreamProvider.autoDispose
    .family<List<GodownStockSummary>, GodownStockFilter>((ref, filter) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchGodownStock(
    godownId: filter.godownId,
    commodityId: filter.commodityId,
    includeZeroStock: filter.includeZeroStock,
  );
});

/// Reactive stream of live stock for a specific `(godownId, commodityId)`.
final godownStockItemProvider = StreamProvider.autoDispose
    .family<GodownStockSummary?, ({String godownId, String commodityId})>(
        (ref, key) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchGodownStockItem(
    godownId: key.godownId,
    commodityId: key.commodityId,
  );
});

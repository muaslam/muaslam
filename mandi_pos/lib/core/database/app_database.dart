import 'package:drift/drift.dart';
import 'package:drift_sqlite_async/drift_sqlite_async.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:powersync/powersync.dart' as ps;
import 'package:uuid/uuid.dart';

import '../utils/mandi_math.dart';

part 'app_database.g.dart';

const Uuid _uuid = Uuid();

/// Generates a time-ordered RFC 9562 UUIDv7 string for database primary keys.
String generateUuidV7() => _uuid.v7();

// =============================================================================
// Drift Table Definitions
// =============================================================================

/// Trading parties in the Mandi: farmers (zamindars), buyers, brokers
/// (beoparis), and suppliers.
@DataClassName('Party')
class Parties extends Table {
  @override
  String get tableName => 'parties';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get name => text()();
  TextColumn get urduName => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get city => text().nullable()();

  /// `'farmer'`, `'buyer'`, `'broker'`, `'supplier'`, or `'both'`.
  TextColumn get partyType => text().withDefault(const Constant('both'))();

  /// Opening balance in integer paisa.
  /// Positive = receivable (party owes us), negative = payable (we owe party).
  IntColumn get openingBalancePaisa =>
      integer().withDefault(const Constant(0))();

  /// Optional credit limit in integer paisa.
  IntColumn get creditLimitPaisa => integer().nullable()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Warehouses / storage sheds (Godowns) holding commodity inventory.
@DataClassName('Godown')
class Godowns extends Table {
  @override
  String get tableName => 'godowns';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get name => text()();
  TextColumn get code => text().nullable()();
  TextColumn get location => text().nullable()();
  IntColumn get capacityGrams => integer().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Agricultural commodities traded in the Mandi (e.g. Wheat, Paddy, Rice).
@DataClassName('Commodity')
class Commodities extends Table {
  @override
  String get tableName => 'commodities';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get name => text()();
  TextColumn get urduName => text().nullable()();
  TextColumn get sku => text().nullable()();

  /// Grams per Mun for this commodity (default `40,000` g = 40 Kg).
  IntColumn get defaultGramsPerMun =>
      integer().withDefault(const Constant(MandiMath.defaultGramsPerMun))();

  /// Standard Bori (bag) weight in grams (default `50,000` g = 50 Kg).
  IntColumn get defaultGramsPerBori =>
      integer().withDefault(const Constant(MandiMath.defaultGramsPerBori))();

  /// Standard empty bag tare weight in grams per Bori.
  IntColumn get defaultTareGramsPerBori =>
      integer().withDefault(const Constant(0))();

  /// Default commission rate in basis points (`100` bps = 1%).
  IntColumn get defaultCommissionBps =>
      integer().withDefault(const Constant(0))();

  /// Default indicative rate per Mun in integer paisa.
  IntColumn get defaultRatePerMunPaisa =>
      integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Multi-unit packing definitions for a commodity/product (e.g. 100kg Bori,
/// 50kg Katta, 40kg Mun, 1kg Retail).
@DataClassName('ProductPacking')
class ProductPackings extends Table {
  @override
  String get tableName => 'product_packings';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get commodityId => text()();
  TextColumn get unitName => text()();
  TextColumn get urduUnitName => text().nullable()();

  /// `'bori'`, `'katta'`, `'mun'`, `'kg'`, or `'custom'`.
  TextColumn get unitCode => text().withDefault(const Constant('custom'))();

  /// Weight of one unit in integer grams (e.g. `100000` for 100kg Bori).
  IntColumn get weightGrams => integer()();

  /// Empty bag tare weight per unit in integer grams.
  IntColumn get tareGrams => integer().withDefault(const Constant(0))();

  /// Default rate per packing unit in integer paisa (`0` = derive from Mun).
  IntColumn get ratePaisa => integer().withDefault(const Constant(0))();

  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// POS vouchers / Mandi parchis (sales, purchases, receipts, payments, returns).
@DataClassName('Voucher')
class Vouchers extends Table {
  @override
  String get tableName => 'vouchers';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get voucherNumber => text()();

  /// `'sale'`, `'purchase'`, `'cash_receipt'`, `'cash_payment'`,
  /// `'sale_return'`, `'purchase_return'`, or `'journal'`.
  TextColumn get voucherType => text()();

  TextColumn get partyId => text()();
  TextColumn get godownId => text().nullable()();

  IntColumn get subtotalPaisa => integer().withDefault(const Constant(0))();
  IntColumn get commissionPaisa => integer().withDefault(const Constant(0))();
  IntColumn get expensesPaisa => integer().withDefault(const Constant(0))();
  IntColumn get discountPaisa => integer().withDefault(const Constant(0))();
  IntColumn get totalPaisa => integer().withDefault(const Constant(0))();
  IntColumn get paidPaisa => integer().withDefault(const Constant(0))();

  /// `'draft'`, `'posted'`, or `'void'`.
  TextColumn get status => text().withDefault(const Constant('posted'))();
  TextColumn get notes => text().nullable()();

  DateTimeColumn get voucherDate => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Line items belonging to a sale or purchase [Vouchers] record.
@DataClassName('VoucherItem')
class VoucherItems extends Table {
  @override
  String get tableName => 'voucher_items';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get voucherId => text()();
  TextColumn get commodityId => text()();
  TextColumn get godownId => text().nullable()();

  IntColumn get boriCount => integer().withDefault(const Constant(0))();
  IntColumn get gramsPerBori =>
      integer().withDefault(const Constant(MandiMath.defaultGramsPerBori))();
  IntColumn get grossWeightGrams => integer()();
  IntColumn get tareGrams => integer().withDefault(const Constant(0))();
  IntColumn get netWeightGrams => integer()();
  IntColumn get ratePerMunPaisa => integer()();
  IntColumn get gramsPerMun =>
      integer().withDefault(const Constant(MandiMath.defaultGramsPerMun))();
  IntColumn get lineTotalPaisa => integer()();

  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Immutable ledger of physical stock movements per godown and commodity.
@DataClassName('StockMovement')
class StockMovements extends Table {
  @override
  String get tableName => 'stock_movements';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get godownId => text()();
  TextColumn get commodityId => text()();
  TextColumn get partyId => text().nullable()();
  TextColumn get voucherId => text().nullable()();

  /// `'opening'`, `'purchase_in'`, `'sale_out'`, `'transfer_in'`,
  /// `'transfer_out'`, `'adjustment_in'`, or `'adjustment_out'`.
  TextColumn get movementType => text()();

  /// Signed change in bag count (`+` inward, `-` outward).
  IntColumn get boriDelta => integer().withDefault(const Constant(0))();

  /// Signed change in net weight in grams (`+` inward, `-` outward).
  IntColumn get weightGramsDelta => integer()();

  /// Rate per Mun in paisa at the time of movement (for stock valuation).
  IntColumn get ratePerMunPaisa => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();

  DateTimeColumn get occurredAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Party khata / financial ledger entries (all amounts in integer paisa).
@DataClassName('LedgerEntry')
class LedgerEntries extends Table {
  @override
  String get tableName => 'ledger_entries';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get partyId => text()();
  TextColumn get voucherId => text().nullable()();

  /// `'sale_debit'`, `'purchase_credit'`, `'receipt_credit'`,
  /// `'payment_debit'`, `'commission'`, or `'adjustment'`.
  TextColumn get entryType => text()();

  /// Increases receivable / reduces payable (in integer paisa).
  IntColumn get debitPaisa => integer().withDefault(const Constant(0))();

  /// Reduces receivable / increases payable (in integer paisa).
  IntColumn get creditPaisa => integer().withDefault(const Constant(0))();

  TextColumn get paymentMethod => text().nullable()();
  TextColumn get description => text().nullable()();

  DateTimeColumn get entryDate => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// POS invoices supporting Wholesale (Bori/Mun, Kaat, Arhat, Mazdoori, Kiraya)
/// and Retail (Kg/Packet) billing.
@DataClassName('Invoice')
class Invoices extends Table {
  @override
  String get tableName => 'invoices';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get invoiceNumber => text()();

  /// `'wholesale'` or `'retail'`.
  TextColumn get invoiceMode => text().withDefault(const Constant('wholesale'))();

  /// `'sale'` or `'purchase'`.
  TextColumn get transactionType => text().withDefault(const Constant('sale'))();

  TextColumn get partyId => text()();
  TextColumn get godownId => text().nullable()();

  IntColumn get subtotalPaisa => integer().withDefault(const Constant(0))();
  IntColumn get arhatCommissionBps => integer().withDefault(const Constant(0))();
  IntColumn get arhatCommissionPaisa => integer().withDefault(const Constant(0))();
  IntColumn get mazdooriPaisa => integer().withDefault(const Constant(0))();
  IntColumn get kirayaPaisa => integer().withDefault(const Constant(0))();
  IntColumn get discountPaisa => integer().withDefault(const Constant(0))();
  IntColumn get netTotalPaisa => integer().withDefault(const Constant(0))();
  IntColumn get paidPaisa => integer().withDefault(const Constant(0))();

  TextColumn get paymentMethod => text().withDefault(const Constant('cash'))();
  TextColumn get status => text().withDefault(const Constant('posted'))();
  TextColumn get notes => text().nullable()();

  DateTimeColumn get invoiceDate => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get updatedAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Line items belonging to a POS [Invoices] record.
@DataClassName('InvoiceItem')
class InvoiceItems extends Table {
  @override
  String get tableName => 'invoice_items';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get invoiceId => text()();
  TextColumn get commodityId => text()();
  TextColumn get packingId => text().nullable()();
  TextColumn get godownId => text()();

  /// `'wholesale'` or `'retail'`.
  TextColumn get unitMode => text().withDefault(const Constant('wholesale'))();
  TextColumn get unitLabel => text()();

  /// Whole bori/bag count (wholesale) or integer packet count (retail).
  IntColumn get boriCount => integer().withDefault(const Constant(0))();

  /// Quantity in thousandths of a unit (e.g. `2500` = `2.5` units in retail).
  IntColumn get quantityMilli => integer().withDefault(const Constant(0))();

  IntColumn get grossWeightGrams => integer()();
  IntColumn get kaatTareGrams => integer().withDefault(const Constant(0))();
  IntColumn get netWeightGrams => integer()();

  /// Rate in integer paisa per [rateUnitGrams] (e.g. per 40kg Mun or per packing).
  IntColumn get ratePaisa => integer()();
  IntColumn get rateUnitGrams =>
      integer().withDefault(const Constant(MandiMath.defaultGramsPerMun))();
  IntColumn get lineTotalPaisa => integer()();

  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// POS Khata (party financial ledger) entries written atomically with [Invoices].
@DataClassName('KhataEntry')
class KhataEntries extends Table {
  @override
  String get tableName => 'khata_entries';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get partyId => text()();
  TextColumn get invoiceId => text().nullable()();
  TextColumn get voucherId => text().nullable()();

  /// `'sale_debit'`, `'purchase_credit'`, `'receipt_credit'`,
  /// `'payment_debit'`, or `'adjustment'`.
  TextColumn get entryType => text()();

  IntColumn get debitPaisa => integer().withDefault(const Constant(0))();
  IntColumn get creditPaisa => integer().withDefault(const Constant(0))();
  TextColumn get paymentMethod => text().nullable()();
  TextColumn get description => text().nullable()();

  DateTimeColumn get entryDate => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Empty bag (Bardana) movements per party/godown (e.g. Jute Bori, Katta).
@DataClassName('BardanaMovement')
class BardanaMovements extends Table {
  @override
  String get tableName => 'bardana_movements';

  TextColumn get id => text().clientDefault(generateUuidV7)();
  TextColumn get partyId => text()();
  TextColumn get godownId => text().nullable()();
  TextColumn get invoiceId => text().nullable()();
  TextColumn get commodityId => text().nullable()();
  TextColumn get packingId => text().nullable()();

  /// E.g. `'100kg Bori'`, `'50kg Katta'`, `'Jute Bori'`.
  TextColumn get bardanaType => text()();

  /// Signed change in bag count (`-` issued to customer, `+` returned/received).
  IntColumn get quantityDelta => integer()();

  /// `'sale_out'`, `'purchase_in'`, `'return_in'`, `'return_out'`, or `'adjustment'`.
  TextColumn get movementType => text()();

  IntColumn get unitValuePaisa => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();

  DateTimeColumn get occurredAt => dateTime().clientDefault(DateTime.now)();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// =============================================================================
// PowerSync Schema (1-to-1 mirror of Drift tables)
// =============================================================================

/// PowerSync client schema mirroring all Drift tables.
///
/// Note: PowerSync implicitly manages the `id TEXT PRIMARY KEY` column on each
/// table, and Drift stores `DateTimeColumn` / `BoolColumn` values as SQLite
/// `INTEGER` columns.
final ps.Schema powerSyncSchema = ps.Schema([
  ps.Table('parties', [
    ps.Column.text('name'),
    ps.Column.text('urdu_name'),
    ps.Column.text('phone'),
    ps.Column.text('address'),
    ps.Column.text('city'),
    ps.Column.text('party_type'),
    ps.Column.integer('opening_balance_paisa'),
    ps.Column.integer('credit_limit_paisa'),
    ps.Column.integer('is_active'),
    ps.Column.integer('created_at'),
    ps.Column.integer('updated_at'),
  ]),
  ps.Table('godowns', [
    ps.Column.text('name'),
    ps.Column.text('code'),
    ps.Column.text('location'),
    ps.Column.integer('capacity_grams'),
    ps.Column.integer('is_active'),
    ps.Column.integer('created_at'),
    ps.Column.integer('updated_at'),
  ]),
  ps.Table('commodities', [
    ps.Column.text('name'),
    ps.Column.text('urdu_name'),
    ps.Column.text('sku'),
    ps.Column.integer('default_grams_per_mun'),
    ps.Column.integer('default_grams_per_bori'),
    ps.Column.integer('default_tare_grams_per_bori'),
    ps.Column.integer('default_commission_bps'),
    ps.Column.integer('default_rate_per_mun_paisa'),
    ps.Column.integer('is_active'),
    ps.Column.integer('created_at'),
    ps.Column.integer('updated_at'),
  ]),
  ps.Table('product_packings', [
    ps.Column.text('commodity_id'),
    ps.Column.text('unit_name'),
    ps.Column.text('urdu_unit_name'),
    ps.Column.text('unit_code'),
    ps.Column.integer('weight_grams'),
    ps.Column.integer('tare_grams'),
    ps.Column.integer('rate_paisa'),
    ps.Column.integer('is_default'),
    ps.Column.integer('sort_order'),
    ps.Column.integer('is_active'),
    ps.Column.integer('created_at'),
    ps.Column.integer('updated_at'),
  ]),
  ps.Table('vouchers', [
    ps.Column.text('voucher_number'),
    ps.Column.text('voucher_type'),
    ps.Column.text('party_id'),
    ps.Column.text('godown_id'),
    ps.Column.integer('subtotal_paisa'),
    ps.Column.integer('commission_paisa'),
    ps.Column.integer('expenses_paisa'),
    ps.Column.integer('discount_paisa'),
    ps.Column.integer('total_paisa'),
    ps.Column.integer('paid_paisa'),
    ps.Column.text('status'),
    ps.Column.text('notes'),
    ps.Column.integer('voucher_date'),
    ps.Column.integer('created_at'),
    ps.Column.integer('updated_at'),
  ]),
  ps.Table('voucher_items', [
    ps.Column.text('voucher_id'),
    ps.Column.text('commodity_id'),
    ps.Column.text('godown_id'),
    ps.Column.integer('bori_count'),
    ps.Column.integer('grams_per_bori'),
    ps.Column.integer('gross_weight_grams'),
    ps.Column.integer('tare_grams'),
    ps.Column.integer('net_weight_grams'),
    ps.Column.integer('rate_per_mun_paisa'),
    ps.Column.integer('grams_per_mun'),
    ps.Column.integer('line_total_paisa'),
    ps.Column.integer('created_at'),
  ]),
  ps.Table('stock_movements', [
    ps.Column.text('godown_id'),
    ps.Column.text('commodity_id'),
    ps.Column.text('party_id'),
    ps.Column.text('voucher_id'),
    ps.Column.text('movement_type'),
    ps.Column.integer('bori_delta'),
    ps.Column.integer('weight_grams_delta'),
    ps.Column.integer('rate_per_mun_paisa'),
    ps.Column.text('notes'),
    ps.Column.integer('occurred_at'),
    ps.Column.integer('created_at'),
  ]),
  ps.Table('ledger_entries', [
    ps.Column.text('party_id'),
    ps.Column.text('voucher_id'),
    ps.Column.text('entry_type'),
    ps.Column.integer('debit_paisa'),
    ps.Column.integer('credit_paisa'),
    ps.Column.text('payment_method'),
    ps.Column.text('description'),
    ps.Column.integer('entry_date'),
    ps.Column.integer('created_at'),
  ]),
  ps.Table('invoices', [
    ps.Column.text('invoice_number'),
    ps.Column.text('invoice_mode'),
    ps.Column.text('transaction_type'),
    ps.Column.text('party_id'),
    ps.Column.text('godown_id'),
    ps.Column.integer('subtotal_paisa'),
    ps.Column.integer('arhat_commission_bps'),
    ps.Column.integer('arhat_commission_paisa'),
    ps.Column.integer('mazdoori_paisa'),
    ps.Column.integer('kiraya_paisa'),
    ps.Column.integer('discount_paisa'),
    ps.Column.integer('net_total_paisa'),
    ps.Column.integer('paid_paisa'),
    ps.Column.text('payment_method'),
    ps.Column.text('status'),
    ps.Column.text('notes'),
    ps.Column.integer('invoice_date'),
    ps.Column.integer('created_at'),
    ps.Column.integer('updated_at'),
  ]),
  ps.Table('invoice_items', [
    ps.Column.text('invoice_id'),
    ps.Column.text('commodity_id'),
    ps.Column.text('packing_id'),
    ps.Column.text('godown_id'),
    ps.Column.text('unit_mode'),
    ps.Column.text('unit_label'),
    ps.Column.integer('bori_count'),
    ps.Column.integer('quantity_milli'),
    ps.Column.integer('gross_weight_grams'),
    ps.Column.integer('kaat_tare_grams'),
    ps.Column.integer('net_weight_grams'),
    ps.Column.integer('rate_paisa'),
    ps.Column.integer('rate_unit_grams'),
    ps.Column.integer('line_total_paisa'),
    ps.Column.integer('created_at'),
  ]),
  ps.Table('khata_entries', [
    ps.Column.text('party_id'),
    ps.Column.text('invoice_id'),
    ps.Column.text('voucher_id'),
    ps.Column.text('entry_type'),
    ps.Column.integer('debit_paisa'),
    ps.Column.integer('credit_paisa'),
    ps.Column.text('payment_method'),
    ps.Column.text('description'),
    ps.Column.integer('entry_date'),
    ps.Column.integer('created_at'),
  ]),
  ps.Table('bardana_movements', [
    ps.Column.text('party_id'),
    ps.Column.text('godown_id'),
    ps.Column.text('invoice_id'),
    ps.Column.text('commodity_id'),
    ps.Column.text('packing_id'),
    ps.Column.text('bardana_type'),
    ps.Column.integer('quantity_delta'),
    ps.Column.text('movement_type'),
    ps.Column.integer('unit_value_paisa'),
    ps.Column.text('notes'),
    ps.Column.integer('occurred_at'),
    ps.Column.integer('created_at'),
  ]),
]);

// =============================================================================
// Reactive Projection Models
// =============================================================================

/// Computed live balance for a single party from its opening balance and
/// posted [LedgerEntries].
@immutable
class PartyBalanceSummary {
  const PartyBalanceSummary({
    required this.partyId,
    required this.partyName,
    required this.urduName,
    required this.phone,
    required this.partyType,
    required this.openingBalancePaisa,
    required this.totalDebitPaisa,
    required this.totalCreditPaisa,
    required this.currentBalancePaisa,
    required this.isActive,
  });

  final String partyId;
  final String partyName;
  final String? urduName;
  final String? phone;
  final String partyType;
  final int openingBalancePaisa;
  final int totalDebitPaisa;
  final int totalCreditPaisa;
  final int currentBalancePaisa;
  final bool isActive;

  /// True when the party owes us money (`currentBalancePaisa > 0`).
  bool get isReceivable => currentBalancePaisa > 0;

  /// True when we owe the party money (`currentBalancePaisa < 0`).
  bool get isPayable => currentBalancePaisa < 0;

  /// True when the account is settled (`currentBalancePaisa == 0`).
  bool get isSettled => currentBalancePaisa == 0;

  /// Formatted absolute balance string in Rupees.
  String get formattedAbsBalance =>
      MandiMath.formatPaisa(currentBalancePaisa.abs());
}

/// Computed live stock balance for a `(godown, commodity)` pair aggregated
/// from [StockMovements].
@immutable
class GodownStockSummary {
  const GodownStockSummary({
    required this.godownId,
    required this.godownName,
    required this.godownCode,
    required this.commodityId,
    required this.commodityName,
    required this.commodityUrduName,
    required this.gramsPerMun,
    required this.gramsPerBori,
    required this.totalBori,
    required this.totalWeightGrams,
  });

  final String godownId;
  final String godownName;
  final String? godownCode;
  final String commodityId;
  final String commodityName;
  final String? commodityUrduName;
  final int gramsPerMun;
  final int gramsPerBori;
  final int totalBori;
  final int totalWeightGrams;

  /// Stock weight broken down into Mun + remaining Kg.
  MunWeight get munWeight =>
      MandiMath.gramsToMunKg(totalWeightGrams, gramsPerMun: gramsPerMun);

  /// Stock weight broken down into Bori + loose Kg based on commodity packing.
  BoriWeight get boriWeight =>
      MandiMath.gramsToBori(totalWeightGrams, gramsPerBori: gramsPerBori);
}

/// Product ([Commodity]) paired with its ordered list of [ProductPacking]s
/// (e.g. 100kg Bori, 50kg Katta, 40kg Mun, 1kg Retail).
@immutable
class ProductWithPackings {
  const ProductWithPackings({
    required this.product,
    required this.packings,
  });

  final Commodity product;
  final List<ProductPacking> packings;

  /// Returns the default packing if marked, or the first packing if present.
  ProductPacking? get defaultPacking {
    if (packings.isEmpty) return null;
    for (final p in packings) {
      if (p.isDefault) return p;
    }
    return packings.first;
  }

  /// Effective rate in integer paisa for [packing]: uses explicit
  /// [ProductPacking.ratePaisa] when `> 0`, otherwise derives proportionally
  /// from [Commodity.defaultRatePerMunPaisa].
  int effectiveRatePaisa(ProductPacking packing) {
    if (packing.ratePaisa > 0) return packing.ratePaisa;
    if (product.defaultRatePerMunPaisa <= 0) return 0;
    return MandiMath.amountFromPerMunRate(
      weightGrams: packing.weightGrams,
      ratePerMunPaisa: product.defaultRatePerMunPaisa,
      gramsPerMun: product.defaultGramsPerMun,
    );
  }
}

// =============================================================================
// Drift Database
// =============================================================================

@DriftDatabase(
  tables: [
    Parties,
    Godowns,
    Commodities,
    ProductPackings,
    Vouchers,
    VoucherItems,
    StockMovements,
    LedgerEntries,
    Invoices,
    InvoiceItems,
    KhataEntries,
    BardanaMovements,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// Connects Drift to a [ps.PowerSyncDatabase] using `drift_sqlite_async`.
  ///
  /// PowerSync manages the SQLite schema via [powerSyncSchema], so Drift skips
  /// running DDL statements during [migration].
  AppDatabase.fromPowerSync(ps.PowerSyncDatabase powerSyncDb)
      : _managedByPowerSync = true,
        super(SqliteAsyncDriftConnection(powerSyncDb));

  /// Opens a standalone Drift database (e.g., `NativeDatabase.memory()` in
  /// unit tests) where Drift manages table creation.
  AppDatabase.forTesting(super.executor) : _managedByPowerSync = false;

  final bool _managedByPowerSync;

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          if (!_managedByPowerSync) {
            await m.createAll();
          }
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (!_managedByPowerSync) {
            if (from < 2) {
              await m.createTable(productPackings);
            }
            if (from < 3) {
              await m.createTable(invoices);
              await m.createTable(invoiceItems);
              await m.createTable(khataEntries);
              await m.createTable(bardanaMovements);
            }
          }
        },
      );

  /// Initializes a local [ps.PowerSyncDatabase] with [powerSyncSchema] and
  /// returns both the PowerSync instance and the connected [AppDatabase].
  static Future<({ps.PowerSyncDatabase powerSyncDb, AppDatabase appDb})>
      openWithPowerSync({
    String dbFileName = 'mandi_pos.db',
  }) async {
    final dir = await getApplicationSupportDirectory();
    final dbPath = p.join(dir.path, dbFileName);
    final powerSyncDb = ps.PowerSyncDatabase(
      schema: powerSyncSchema,
      path: dbPath,
    );
    await powerSyncDb.initialize();
    final appDb = AppDatabase.fromPowerSync(powerSyncDb);
    return (powerSyncDb: powerSyncDb, appDb: appDb);
  }

  // ---------------------------------------------------------------------------
  // Reactive Streams: Party Balances & Khata
  // ---------------------------------------------------------------------------

  /// Watches computed balances for all parties (optionally filtered by
  /// [partyType], [activeOnly], and [searchQuery]).
  ///
  /// Automatically emits whenever rows in `parties` or `ledger_entries` are
  /// inserted, updated, deleted, or synced via PowerSync.
  Stream<List<PartyBalanceSummary>> watchPartyBalances({
    String? partyType,
    bool activeOnly = true,
    String? searchQuery,
  }) {
    final whereClauses = <String>[];
    final variables = <Variable<Object>>[];

    if (activeOnly) {
      whereClauses.add('p.is_active = 1');
    }
    if (partyType != null && partyType.isNotEmpty) {
      whereClauses.add('p.party_type = ?');
      variables.add(Variable.withString(partyType));
    }
    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final pattern = '%${searchQuery.trim()}%';
      whereClauses.add(
        '(p.name LIKE ? OR p.urdu_name LIKE ? OR p.phone LIKE ?)',
      );
      variables
        ..add(Variable.withString(pattern))
        ..add(Variable.withString(pattern))
        ..add(Variable.withString(pattern));
    }

    final whereSql =
        whereClauses.isEmpty ? '' : 'WHERE ${whereClauses.join(' AND ')}';

    return customSelect(
      '''
      SELECT
        p.id AS party_id,
        p.name AS party_name,
        p.urdu_name AS urdu_name,
        p.phone AS phone,
        p.party_type AS party_type,
        p.opening_balance_paisa AS opening_balance_paisa,
        p.is_active AS is_active,
        COALESCE(SUM(l.debit_paisa), 0) AS total_debit_paisa,
        COALESCE(SUM(l.credit_paisa), 0) AS total_credit_paisa,
        p.opening_balance_paisa + COALESCE(SUM(l.debit_paisa), 0) - COALESCE(SUM(l.credit_paisa), 0) AS current_balance_paisa
      FROM parties p
      LEFT JOIN (
        SELECT party_id, debit_paisa, credit_paisa FROM ledger_entries
        UNION ALL
        SELECT party_id, debit_paisa, credit_paisa FROM khata_entries
      ) l ON l.party_id = p.id
      $whereSql
      GROUP BY p.id
      ORDER BY p.name COLLATE NOCASE ASC
      ''',
      variables: variables,
      readsFrom: {parties, ledgerEntries, khataEntries},
    ).watch().map((rows) => rows.map(_mapPartyBalanceRow).toList());
  }

  /// Watches the live balance summary for a single party by [partyId].
  Stream<PartyBalanceSummary?> watchPartyBalance(String partyId) {
    return customSelect(
      '''
      SELECT
        p.id AS party_id,
        p.name AS party_name,
        p.urdu_name AS urdu_name,
        p.phone AS phone,
        p.party_type AS party_type,
        p.opening_balance_paisa AS opening_balance_paisa,
        p.is_active AS is_active,
        COALESCE(SUM(l.debit_paisa), 0) AS total_debit_paisa,
        COALESCE(SUM(l.credit_paisa), 0) AS total_credit_paisa,
        p.opening_balance_paisa + COALESCE(SUM(l.debit_paisa), 0) - COALESCE(SUM(l.credit_paisa), 0) AS current_balance_paisa
      FROM parties p
      LEFT JOIN (
        SELECT party_id, debit_paisa, credit_paisa FROM ledger_entries
        UNION ALL
        SELECT party_id, debit_paisa, credit_paisa FROM khata_entries
      ) l ON l.party_id = p.id
      WHERE p.id = ?
      GROUP BY p.id
      ''',
      variables: [Variable.withString(partyId)],
      readsFrom: {parties, ledgerEntries, khataEntries},
    ).watchSingleOrNull().map(
          (row) => row == null ? null : _mapPartyBalanceRow(row),
        );
  }

  /// Watches chronological khata entries for a single party.
  Stream<List<KhataEntry>> watchPartyKhataEntries(String partyId) {
    return (select(khataEntries)
          ..where((e) => e.partyId.equals(partyId))
          ..orderBy([
            (e) => OrderingTerm(expression: e.entryDate, mode: OrderingMode.desc),
            (e) => OrderingTerm(expression: e.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  /// Watches recent POS [Invoices] ordered newest first.
  Stream<List<Invoice>> watchInvoices({int limit = 50}) {
    return (select(invoices)
          ..orderBy([
            (i) =>
                OrderingTerm(expression: i.invoiceDate, mode: OrderingMode.desc),
            (i) =>
                OrderingTerm(expression: i.createdAt, mode: OrderingMode.desc),
          ])
          ..limit(limit))
        .watch();
  }

  /// Watches Bardana (empty bag) movements for [partyId].
  Stream<List<BardanaMovement>> watchPartyBardanaMovements(String partyId) {
    return (select(bardanaMovements)
          ..where((b) => b.partyId.equals(partyId))
          ..orderBy([
            (b) =>
                OrderingTerm(expression: b.occurredAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  /// Watches chronological khata entries for a single party.
  Stream<List<LedgerEntry>> watchPartyLedger(String partyId) {
    return (select(ledgerEntries)
          ..where((e) => e.partyId.equals(partyId))
          ..orderBy([
            (e) => OrderingTerm(expression: e.entryDate, mode: OrderingMode.desc),
            (e) => OrderingTerm(expression: e.createdAt, mode: OrderingMode.desc),
          ]))
        .watch();
  }

  // ---------------------------------------------------------------------------
  // Reactive Streams: Godown Stock & Movements
  // ---------------------------------------------------------------------------

  /// Watches live stock balances grouped by `(godown, commodity)`.
  ///
  /// Automatically emits whenever `godowns`, `commodities`, or
  /// `stock_movements` change.
  Stream<List<GodownStockSummary>> watchGodownStock({
    String? godownId,
    String? commodityId,
    bool includeZeroStock = false,
  }) {
    final whereClauses = <String>[];
    final variables = <Variable<Object>>[];

    if (godownId != null && godownId.isNotEmpty) {
      whereClauses.add('sm.godown_id = ?');
      variables.add(Variable.withString(godownId));
    }
    if (commodityId != null && commodityId.isNotEmpty) {
      whereClauses.add('sm.commodity_id = ?');
      variables.add(Variable.withString(commodityId));
    }

    final whereSql =
        whereClauses.isEmpty ? '' : 'WHERE ${whereClauses.join(' AND ')}';
    final havingSql = includeZeroStock
        ? ''
        : 'HAVING COALESCE(SUM(sm.weight_grams_delta), 0) != 0 OR COALESCE(SUM(sm.bori_delta), 0) != 0';

    return customSelect(
      '''
      SELECT
        g.id AS godown_id,
        g.name AS godown_name,
        g.code AS godown_code,
        c.id AS commodity_id,
        c.name AS commodity_name,
        c.urdu_name AS commodity_urdu_name,
        c.default_grams_per_mun AS grams_per_mun,
        c.default_grams_per_bori AS grams_per_bori,
        COALESCE(SUM(sm.bori_delta), 0) AS total_bori,
        COALESCE(SUM(sm.weight_grams_delta), 0) AS total_weight_grams
      FROM stock_movements sm
      INNER JOIN godowns g ON g.id = sm.godown_id
      INNER JOIN commodities c ON c.id = sm.commodity_id
      $whereSql
      GROUP BY g.id, c.id
      $havingSql
      ORDER BY g.name COLLATE NOCASE ASC, c.name COLLATE NOCASE ASC
      ''',
      variables: variables,
      readsFrom: {godowns, commodities, stockMovements},
    ).watch().map((rows) => rows.map(_mapGodownStockRow).toList());
  }

  /// Watches live stock for a specific [godownId] and [commodityId].
  Stream<GodownStockSummary?> watchGodownStockItem({
    required String godownId,
    required String commodityId,
  }) {
    return customSelect(
      '''
      SELECT
        g.id AS godown_id,
        g.name AS godown_name,
        g.code AS godown_code,
        c.id AS commodity_id,
        c.name AS commodity_name,
        c.urdu_name AS commodity_urdu_name,
        c.default_grams_per_mun AS grams_per_mun,
        c.default_grams_per_bori AS grams_per_bori,
        COALESCE(SUM(sm.bori_delta), 0) AS total_bori,
        COALESCE(SUM(sm.weight_grams_delta), 0) AS total_weight_grams
      FROM stock_movements sm
      INNER JOIN godowns g ON g.id = sm.godown_id
      INNER JOIN commodities c ON c.id = sm.commodity_id
      WHERE sm.godown_id = ? AND sm.commodity_id = ?
      GROUP BY g.id, c.id
      ''',
      variables: [
        Variable.withString(godownId),
        Variable.withString(commodityId),
      ],
      readsFrom: {godowns, commodities, stockMovements},
    ).watchSingleOrNull().map(
          (row) => row == null ? null : _mapGodownStockRow(row),
        );
  }

  /// Watches recent stock movements, optionally filtered by [godownId] or
  /// [commodityId].
  Stream<List<StockMovement>> watchStockMovements({
    String? godownId,
    String? commodityId,
    int limit = 100,
  }) {
    final query = select(stockMovements);
    if (godownId != null && godownId.isNotEmpty) {
      query.where((s) => s.godownId.equals(godownId));
    }
    if (commodityId != null && commodityId.isNotEmpty) {
      query.where((s) => s.commodityId.equals(commodityId));
    }
    query
      ..orderBy([
        (s) => OrderingTerm(expression: s.occurredAt, mode: OrderingMode.desc),
        (s) => OrderingTerm(expression: s.createdAt, mode: OrderingMode.desc),
      ])
      ..limit(limit);
    return query.watch();
  }

  // ---------------------------------------------------------------------------
  // Reactive Streams: Master Data (Godowns, Products + Packings, Parties)
  // ---------------------------------------------------------------------------

  /// Watches all [Godowns], optionally filtered by [activeOnly] and
  /// [searchQuery] (matches name, code, or location).
  Stream<List<Godown>> watchGodowns({
    bool activeOnly = false,
    String? searchQuery,
  }) {
    final query = select(godowns);
    if (activeOnly) {
      query.where((g) => g.isActive.equals(true));
    }
    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final pattern = '%${searchQuery.trim()}%';
      query.where(
        (g) =>
            g.name.like(pattern) |
            g.code.like(pattern) |
            g.location.like(pattern),
      );
    }
    query.orderBy([
      (g) => OrderingTerm(expression: g.isActive, mode: OrderingMode.desc),
      (g) => OrderingTerm(expression: g.name, mode: OrderingMode.asc),
    ]);
    return query.watch();
  }

  /// Watches all products ([Commodities]) joined with their [ProductPackings]
  /// (e.g. 100kg Bori, 50kg Katta, 40kg Mun, 1kg Retail).
  Stream<List<ProductWithPackings>> watchProductsWithPackings({
    bool activeOnly = false,
    String? searchQuery,
  }) {
    final joined = select(commodities).join([
      leftOuterJoin(
        productPackings,
        productPackings.commodityId.equalsExp(commodities.id),
      ),
    ]);

    if (activeOnly) {
      joined.where(commodities.isActive.equals(true));
    }
    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final pattern = '%${searchQuery.trim()}%';
      joined.where(
        commodities.name.like(pattern) |
            commodities.urduName.like(pattern) |
            commodities.sku.like(pattern),
      );
    }

    joined.orderBy([
      OrderingTerm(
        expression: commodities.isActive,
        mode: OrderingMode.desc,
      ),
      OrderingTerm(
        expression: commodities.name,
        mode: OrderingMode.asc,
      ),
      OrderingTerm(
        expression: productPackings.sortOrder,
        mode: OrderingMode.asc,
      ),
      OrderingTerm(
        expression: productPackings.weightGrams,
        mode: OrderingMode.desc,
      ),
    ]);

    return joined.watch().map((rows) {
      final byId = <String, ({Commodity product, List<ProductPacking> packings})>{};
      for (final row in rows) {
        final commodity = row.readTable(commodities);
        final packing = row.readTableOrNull(productPackings);
        final entry = byId.putIfAbsent(
          commodity.id,
          () => (product: commodity, packings: <ProductPacking>[]),
        );
        if (packing != null && packing.isActive) {
          entry.packings.add(packing);
        }
      }
      return byId.values
          .map(
            (e) => ProductWithPackings(
              product: e.product,
              packings: e.packings,
            ),
          )
          .toList();
    });
  }

  /// Watches all [Parties], optionally filtered by [partyType], [activeOnly],
  /// and [searchQuery] (matches English name, Urdu name, phone, or city).
  Stream<List<Party>> watchParties({
    String? partyType,
    bool activeOnly = false,
    String? searchQuery,
  }) {
    final query = select(parties);
    if (activeOnly) {
      query.where((p) => p.isActive.equals(true));
    }
    if (partyType != null && partyType.isNotEmpty) {
      query.where((p) => p.partyType.equals(partyType));
    }
    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final pattern = '%${searchQuery.trim()}%';
      query.where(
        (p) =>
            p.name.like(pattern) |
            p.urduName.like(pattern) |
            p.phone.like(pattern) |
            p.city.like(pattern),
      );
    }
    query.orderBy([
      (p) => OrderingTerm(expression: p.isActive, mode: OrderingMode.desc),
      (p) => OrderingTerm(expression: p.name, mode: OrderingMode.asc),
    ]);
    return query.watch();
  }

  // ---------------------------------------------------------------------------
  // Row Mappers
  // ---------------------------------------------------------------------------

  PartyBalanceSummary _mapPartyBalanceRow(QueryRow row) {
    return PartyBalanceSummary(
      partyId: row.read<String>('party_id'),
      partyName: row.read<String>('party_name'),
      urduName: row.readNullable<String>('urdu_name'),
      phone: row.readNullable<String>('phone'),
      partyType: row.read<String>('party_type'),
      openingBalancePaisa: row.read<int>('opening_balance_paisa'),
      totalDebitPaisa: row.read<int>('total_debit_paisa'),
      totalCreditPaisa: row.read<int>('total_credit_paisa'),
      currentBalancePaisa: row.read<int>('current_balance_paisa'),
      isActive: row.read<bool>('is_active'),
    );
  }

  GodownStockSummary _mapGodownStockRow(QueryRow row) {
    return GodownStockSummary(
      godownId: row.read<String>('godown_id'),
      godownName: row.read<String>('godown_name'),
      godownCode: row.readNullable<String>('godown_code'),
      commodityId: row.read<String>('commodity_id'),
      commodityName: row.read<String>('commodity_name'),
      commodityUrduName: row.readNullable<String>('commodity_urdu_name'),
      gramsPerMun: row.read<int>('grams_per_mun'),
      gramsPerBori: row.read<int>('grams_per_bori'),
      totalBori: row.read<int>('total_bori'),
      totalWeightGrams: row.read<int>('total_weight_grams'),
    );
  }
}

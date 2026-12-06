import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meta/meta.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/mandi_math.dart';

/// POS billing modes: Wholesale (Bori/Mun + Kaat + Arhat/Mazdoori/Kiraya)
/// vs Retail (Kg/Packet fast counter checkout).
enum PosBillingMode {
  wholesale(dbValue: 'wholesale', label: 'Wholesale (تھوک)'),
  retail(dbValue: 'retail', label: 'Retail (پرچون)');

  const PosBillingMode({required this.dbValue, required this.label});

  final String dbValue;
  final String label;
}

/// Direction of the POS invoice.
enum PosTransactionType {
  sale(dbValue: 'sale', label: 'Sale (فروخت)'),
  purchase(dbValue: 'purchase', label: 'Purchase (خریداری)');

  const PosTransactionType({required this.dbValue, required this.label});

  final String dbValue;
  final String label;
}

/// Payment channel for immediate settlement at POS.
enum PosPaymentMethod {
  cash(dbValue: 'cash', label: 'Cash (نقد)'),
  bank(dbValue: 'bank', label: 'Bank'),
  mobileWallet(dbValue: 'mobile_wallet', label: 'JazzCash / Easypaisa'),
  cheque(dbValue: 'cheque', label: 'Cheque'),
  credit(dbValue: 'credit', label: 'Credit (ادھار)');

  const PosPaymentMethod({required this.dbValue, required this.label});

  final String dbValue;
  final String label;
}

/// Immutable cart line item in the POS bill.
@immutable
class PosCartLine {
  const PosCartLine({
    required this.id,
    required this.commodity,
    required this.packing,
    required this.godown,
    required this.unitMode,
    required this.unitLabel,
    required this.boriCount,
    required this.quantityMilli,
    required this.grossWeightGrams,
    required this.kaatTareGrams,
    required this.netWeightGrams,
    required this.ratePaisa,
    required this.rateUnitGrams,
    required this.lineTotalPaisa,
    required this.trackBardana,
    required this.bardanaQty,
    required this.bardanaType,
  });

  final String id;
  final Commodity commodity;
  final ProductPacking? packing;
  final Godown godown;
  final PosBillingMode unitMode;
  final String unitLabel;
  final int boriCount;
  final int quantityMilli;
  final int grossWeightGrams;
  final int kaatTareGrams;
  final int netWeightGrams;
  final int ratePaisa;
  final int rateUnitGrams;
  final int lineTotalPaisa;
  final bool trackBardana;
  final int bardanaQty;
  final String bardanaType;

  /// Rate converted to per-Mun in paisa for `stock_movements` valuation.
  int get equivalentRatePerMunPaisa {
    if (rateUnitGrams == commodity.defaultGramsPerMun) {
      return ratePaisa;
    }
    return MandiMath.roundDivision(
      BigInt.from(ratePaisa) * BigInt.from(commodity.defaultGramsPerMun),
      BigInt.from(rateUnitGrams),
    );
  }
}

/// Result returned after successfully posting an atomic POS invoice.
@immutable
class PostedInvoiceResult {
  const PostedInvoiceResult({
    required this.invoiceId,
    required this.invoiceNumber,
    required this.netTotalPaisa,
    required this.paidPaisa,
  });

  final String invoiceId;
  final String invoiceNumber;
  final int netTotalPaisa;
  final int paidPaisa;
}

/// Full POS bill state managed by [PosBillingController].
@immutable
class PosBillState {
  PosBillState({
    this.mode = PosBillingMode.wholesale,
    this.transactionType = PosTransactionType.sale,
    this.selectedPartyId,
    this.selectedGodownId,
    this.lines = const [],
    this.arhatCommissionBps = 0,
    this.arhatOverridePaisa,
    this.mazdooriPaisa = 0,
    this.kirayaPaisa = 0,
    this.discountPaisa = 0,
    this.paidPaisa = 0,
    this.paymentMethod = PosPaymentMethod.cash,
    DateTime? invoiceDate,
    this.notes = '',
    this.isPosting = false,
  }) : invoiceDate = invoiceDate ?? DateTime.now();

  final PosBillingMode mode;
  final PosTransactionType transactionType;
  final String? selectedPartyId;
  final String? selectedGodownId;
  final List<PosCartLine> lines;
  final int arhatCommissionBps;
  final int? arhatOverridePaisa;
  final int mazdooriPaisa;
  final int kirayaPaisa;
  final int discountPaisa;
  final int paidPaisa;
  final PosPaymentMethod paymentMethod;
  final DateTime invoiceDate;
  final String notes;
  final bool isPosting;

  int get subtotalPaisa => lines.fold(0, (sum, l) => sum + l.lineTotalPaisa);

  int get totalBoriCount => lines.fold(0, (sum, l) => sum + l.boriCount);

  int get totalBardanaQty =>
      lines.fold(0, (sum, l) => sum + (l.trackBardana ? l.bardanaQty : 0));

  int get totalGrossWeightGrams =>
      lines.fold(0, (sum, l) => sum + l.grossWeightGrams);

  int get totalKaatGrams => lines.fold(0, (sum, l) => sum + l.kaatTareGrams);

  int get totalNetWeightGrams =>
      lines.fold(0, (sum, l) => sum + l.netWeightGrams);

  int get arhatCommissionPaisa {
    if (mode == PosBillingMode.retail) return 0;
    if (arhatOverridePaisa != null) return arhatOverridePaisa!;
    if (arhatCommissionBps <= 0 || subtotalPaisa <= 0) return 0;
    return MandiMath.applyBasisPoints(subtotalPaisa, arhatCommissionBps);
  }

  int get effectiveMazdooriPaisa =>
      mode == PosBillingMode.wholesale ? mazdooriPaisa : 0;

  int get effectiveKirayaPaisa =>
      mode == PosBillingMode.wholesale ? kirayaPaisa : 0;

  /// Net invoice total in integer paisa.
  ///
  /// For Wholesale **Sale**: `subtotal + arhat + mazdoori + kiraya - discount`.
  /// For Wholesale **Purchase** (Kachi Parchi): `subtotal - arhat - mazdoori - kiraya - discount`.
  /// For **Retail**: `subtotal - discount`.
  int get netTotalPaisa {
    final charges =
        arhatCommissionPaisa + effectiveMazdooriPaisa + effectiveKirayaPaisa;
    final raw = transactionType == PosTransactionType.sale
        ? subtotalPaisa + charges - discountPaisa
        : subtotalPaisa - charges - discountPaisa;
    return raw < 0 ? 0 : raw;
  }

  /// Unpaid portion remaining on this invoice (`netTotalPaisa - paidPaisa`).
  int get remainingPaisa => netTotalPaisa - paidPaisa;

  /// Signed change to party khata balance (`+` increases receivable, `-` increases payable).
  int get khataDeltaPaisa {
    final unpaid = netTotalPaisa - paidPaisa;
    return transactionType == PosTransactionType.sale ? unpaid : -unpaid;
  }

  PosBillState copyWith({
    PosBillingMode? mode,
    PosTransactionType? transactionType,
    String? Function()? selectedPartyId,
    String? Function()? selectedGodownId,
    List<PosCartLine>? lines,
    int? arhatCommissionBps,
    int? Function()? arhatOverridePaisa,
    int? mazdooriPaisa,
    int? kirayaPaisa,
    int? discountPaisa,
    int? paidPaisa,
    PosPaymentMethod? paymentMethod,
    DateTime? invoiceDate,
    String? notes,
    bool? isPosting,
  }) {
    return PosBillState(
      mode: mode ?? this.mode,
      transactionType: transactionType ?? this.transactionType,
      selectedPartyId:
          selectedPartyId != null ? selectedPartyId() : this.selectedPartyId,
      selectedGodownId: selectedGodownId != null
          ? selectedGodownId()
          : this.selectedGodownId,
      lines: lines ?? this.lines,
      arhatCommissionBps: arhatCommissionBps ?? this.arhatCommissionBps,
      arhatOverridePaisa: arhatOverridePaisa != null
          ? arhatOverridePaisa()
          : this.arhatOverridePaisa,
      mazdooriPaisa: mazdooriPaisa ?? this.mazdooriPaisa,
      kirayaPaisa: kirayaPaisa ?? this.kirayaPaisa,
      discountPaisa: discountPaisa ?? this.discountPaisa,
      paidPaisa: paidPaisa ?? this.paidPaisa,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      notes: notes ?? this.notes,
      isPosting: isPosting ?? this.isPosting,
    );
  }
}

// =============================================================================
// Supporting Stream Providers for POS Billing
// =============================================================================

final posActiveGodownsProvider =
    StreamProvider.autoDispose<List<Godown>>((ref) {
  return ref.watch(appDatabaseProvider).watchGodowns(activeOnly: true);
});

final posActiveProductsProvider =
    StreamProvider.autoDispose<List<ProductWithPackings>>((ref) {
  return ref
      .watch(appDatabaseProvider)
      .watchProductsWithPackings(activeOnly: true);
});

final posActivePartiesProvider =
    StreamProvider.autoDispose<List<PartyBalanceSummary>>((ref) {
  return ref.watch(appDatabaseProvider).watchPartyBalances(activeOnly: true);
});

final posRecentInvoicesProvider =
    StreamProvider.autoDispose<List<Invoice>>((ref) {
  return ref.watch(appDatabaseProvider).watchInvoices(limit: 25);
});

final posBillingControllerProvider =
    StateNotifierProvider.autoDispose<PosBillingController, PosBillState>(
  (ref) => PosBillingController(ref.watch(appDatabaseProvider)),
);

// =============================================================================
// POS Billing Controller & Atomic Drift Transaction
// =============================================================================

class PosBillingController extends StateNotifier<PosBillState> {
  PosBillingController(this._db) : super(PosBillState());

  final AppDatabase _db;

  void setMode(PosBillingMode mode) {
    state = state.copyWith(mode: mode);
  }

  void setTransactionType(PosTransactionType type) {
    state = state.copyWith(transactionType: type);
  }

  void setParty(String? partyId) {
    state = state.copyWith(selectedPartyId: () => partyId);
  }

  void setGodown(String? godownId) {
    state = state.copyWith(selectedGodownId: () => godownId);
  }

  void setArhatBps(int bps) {
    state = state.copyWith(
      arhatCommissionBps: bps < 0 ? 0 : bps,
      arhatOverridePaisa: () => null,
    );
  }

  void setArhatOverridePaisa(int? paisa) {
    state = state.copyWith(
      arhatOverridePaisa: () => paisa != null && paisa >= 0 ? paisa : null,
    );
  }

  void setMazdooriPaisa(int paisa) {
    state = state.copyWith(mazdooriPaisa: paisa < 0 ? 0 : paisa);
  }

  void setKirayaPaisa(int paisa) {
    state = state.copyWith(kirayaPaisa: paisa < 0 ? 0 : paisa);
  }

  void setDiscountPaisa(int paisa) {
    state = state.copyWith(discountPaisa: paisa < 0 ? 0 : paisa);
  }

  void setPaidPaisa(int paisa) {
    state = state.copyWith(paidPaisa: paisa < 0 ? 0 : paisa);
  }

  void payFullCash() {
    state = state.copyWith(
      paidPaisa: state.netTotalPaisa,
      paymentMethod: PosPaymentMethod.cash,
    );
  }

  void setCreditZero() {
    state = state.copyWith(
      paidPaisa: 0,
      paymentMethod: PosPaymentMethod.credit,
    );
  }

  void setPaymentMethod(PosPaymentMethod method) {
    if (method == PosPaymentMethod.credit) {
      state = state.copyWith(paymentMethod: method, paidPaisa: 0);
    } else {
      state = state.copyWith(paymentMethod: method);
    }
  }

  void setInvoiceDate(DateTime date) {
    state = state.copyWith(invoiceDate: date);
  }

  void setNotes(String notes) {
    state = state.copyWith(notes: notes);
  }

  /// Adds a Wholesale line item using Bori/Mun weight, Kaat tare deduction,
  /// and rate per Mun.
  void addWholesaleLine({
    required ProductWithPackings productWithPackings,
    ProductPacking? packing,
    required Godown godown,
    required int boriCount,
    required int grossWeightGrams,
    required int kaatTareGrams,
    required int ratePerMunPaisa,
    bool trackBardana = true,
    int? bardanaQtyOverride,
  }) {
    if (boriCount < 0) {
      throw ArgumentError.value(boriCount, 'boriCount', 'Must be >= 0');
    }
    if (grossWeightGrams <= 0) {
      throw ArgumentError.value(
        grossWeightGrams,
        'grossWeightGrams',
        'Gross weight must be > 0',
      );
    }
    if (kaatTareGrams < 0 || kaatTareGrams >= grossWeightGrams) {
      throw ArgumentError.value(
        kaatTareGrams,
        'kaatTareGrams',
        'Kaat tare must be >= 0 and less than gross weight',
      );
    }
    if (ratePerMunPaisa < 0) {
      throw ArgumentError.value(
        ratePerMunPaisa,
        'ratePerMunPaisa',
        'Rate must be >= 0',
      );
    }

    final commodity = productWithPackings.product;
    final netWeightGrams = grossWeightGrams - kaatTareGrams;
    final lineTotalPaisa = MandiMath.amountFromPerMunRate(
      weightGrams: netWeightGrams,
      ratePerMunPaisa: ratePerMunPaisa,
      gramsPerMun: commodity.defaultGramsPerMun,
    );

    final bardanaCount = bardanaQtyOverride ?? boriCount;
    final unitLabel = packing?.unitName ?? 'Mun (${MandiMath.formatGramsAsKg(commodity.defaultGramsPerMun)})';

    final line = PosCartLine(
      id: generateUuidV7(),
      commodity: commodity,
      packing: packing,
      godown: godown,
      unitMode: PosBillingMode.wholesale,
      unitLabel: unitLabel,
      boriCount: boriCount,
      quantityMilli: boriCount * 1000,
      grossWeightGrams: grossWeightGrams,
      kaatTareGrams: kaatTareGrams,
      netWeightGrams: netWeightGrams,
      ratePaisa: ratePerMunPaisa,
      rateUnitGrams: commodity.defaultGramsPerMun,
      lineTotalPaisa: lineTotalPaisa,
      trackBardana: trackBardana && bardanaCount > 0,
      bardanaQty: bardanaCount,
      bardanaType: packing?.unitName ?? 'Bori',
    );

    // Pre-fill Arhat commission bps from commodity if bill currently has 0 bps.
    final nextArhatBps = state.arhatCommissionBps == 0 &&
            state.lines.isEmpty &&
            commodity.defaultCommissionBps > 0
        ? commodity.defaultCommissionBps
        : state.arhatCommissionBps;

    state = state.copyWith(
      lines: [...state.lines, line],
      arhatCommissionBps: nextArhatBps,
    );
  }

  /// Adds a Retail line item using selected Kg/Packet packing and [quantityMilli]
  /// (`1000` = `1.000` unit, e.g. `2500` = `2.5` Kg or `3000` = `3` packets).
  void addRetailLine({
    required ProductWithPackings productWithPackings,
    ProductPacking? packing,
    required Godown godown,
    required int quantityMilli,
    required int ratePerUnitPaisa,
    bool trackBardana = false,
  }) {
    if (quantityMilli <= 0) {
      throw ArgumentError.value(
        quantityMilli,
        'quantityMilli',
        'Quantity must be > 0',
      );
    }
    if (ratePerUnitPaisa < 0) {
      throw ArgumentError.value(
        ratePerUnitPaisa,
        'ratePerUnitPaisa',
        'Rate must be >= 0',
      );
    }

    final commodity = productWithPackings.product;
    final unitGrams = packing?.weightGrams ?? MandiMath.gramsPerKg;
    final unitLabel = packing?.unitName ?? '1kg Retail';

    final weightGrams = MandiMath.roundDivision(
      BigInt.from(quantityMilli) * BigInt.from(unitGrams),
      BigInt.from(1000),
    );
    final lineTotalPaisa = MandiMath.roundDivision(
      BigInt.from(quantityMilli) * BigInt.from(ratePerUnitPaisa),
      BigInt.from(1000),
    );

    final wholeBags =
        packing != null && packing.unitCode != 'kg' && packing.unitCode != 'mun'
            ? quantityMilli ~/ 1000
            : 0;

    final line = PosCartLine(
      id: generateUuidV7(),
      commodity: commodity,
      packing: packing,
      godown: godown,
      unitMode: PosBillingMode.retail,
      unitLabel: unitLabel,
      boriCount: wholeBags,
      quantityMilli: quantityMilli,
      grossWeightGrams: weightGrams,
      kaatTareGrams: 0,
      netWeightGrams: weightGrams,
      ratePaisa: ratePerUnitPaisa,
      rateUnitGrams: unitGrams,
      lineTotalPaisa: lineTotalPaisa,
      trackBardana: trackBardana && wholeBags > 0,
      bardanaQty: wholeBags,
      bardanaType: unitLabel,
    );

    state = state.copyWith(lines: [...state.lines, line]);
  }

  void removeLine(String lineId) {
    state = state.copyWith(
      lines: state.lines.where((l) => l.id != lineId).toList(),
    );
  }

  void clearCart() {
    state = state.copyWith(
      lines: const [],
      arhatCommissionBps: 0,
      arhatOverridePaisa: () => null,
      mazdooriPaisa: 0,
      kirayaPaisa: 0,
      discountPaisa: 0,
      paidPaisa: 0,
      notes: '',
    );
  }

  /// Atomically writes `invoices`, `invoice_items`, `stock_movements`,
  /// `khata_entries`, and `bardana_movements` inside one Drift transaction.
  Future<PostedInvoiceResult> postInvoice() async {
    final partyId = state.selectedPartyId;
    if (partyId == null || partyId.isEmpty) {
      throw StateError('Please select a Party before posting the bill.');
    }
    if (state.lines.isEmpty) {
      throw StateError('Add at least one item before posting the bill.');
    }
    if (state.paidPaisa < 0) {
      throw StateError('Paid amount cannot be negative.');
    }

    state = state.copyWith(isPosting: true);
    try {
      final snapshot = state;
      final now = DateTime.now();
      final invoiceId = generateUuidV7();
      final isSale = snapshot.transactionType == PosTransactionType.sale;
      final prefix = !isSale
          ? 'PUR'
          : (snapshot.mode == PosBillingMode.wholesale ? 'WSL' : 'RTL');

      late PostedInvoiceResult result;

      await _db.transaction(() async {
        final existingInvoices = await _db.select(_db.invoices).get();
        final seq = (existingInvoices.length + 1).toString().padLeft(4, '0');
        final d = snapshot.invoiceDate;
        final dateTag =
            '${d.year}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';
        final invoiceNumber = '$prefix-$dateTag-$seq';

        final subtotal = snapshot.subtotalPaisa;
        final arhatPaisa = snapshot.arhatCommissionPaisa;
        final mazdoori = snapshot.effectiveMazdooriPaisa;
        final kiraya = snapshot.effectiveKirayaPaisa;
        final discount = snapshot.discountPaisa;
        final netTotal = snapshot.netTotalPaisa;
        final paid = snapshot.paidPaisa;
        final notesVal =
            snapshot.notes.trim().isEmpty ? null : snapshot.notes.trim();

        // 1. Insert Invoice header
        await _db.into(_db.invoices).insert(
              InvoicesCompanion.insert(
                id: Value(invoiceId),
                invoiceNumber: invoiceNumber,
                invoiceMode: Value(snapshot.mode.dbValue),
                transactionType: Value(snapshot.transactionType.dbValue),
                partyId: partyId,
                godownId: Value(
                  snapshot.selectedGodownId ?? snapshot.lines.first.godown.id,
                ),
                subtotalPaisa: Value(subtotal),
                arhatCommissionBps: Value(snapshot.arhatCommissionBps),
                arhatCommissionPaisa: Value(arhatPaisa),
                mazdooriPaisa: Value(mazdoori),
                kirayaPaisa: Value(kiraya),
                discountPaisa: Value(discount),
                netTotalPaisa: Value(netTotal),
                paidPaisa: Value(paid),
                paymentMethod: Value(snapshot.paymentMethod.dbValue),
                status: const Value('posted'),
                notes: Value(notesVal),
                invoiceDate: Value(snapshot.invoiceDate),
                createdAt: Value(now),
                updatedAt: Value(now),
              ),
            );

        // 2 & 3 & 5. Insert InvoiceItems, StockMovements, and BardanaMovements
        for (final line in snapshot.lines) {
          await _db.into(_db.invoiceItems).insert(
                InvoiceItemsCompanion.insert(
                  id: Value(generateUuidV7()),
                  invoiceId: invoiceId,
                  commodityId: line.commodity.id,
                  packingId: Value(line.packing?.id),
                  godownId: line.godown.id,
                  unitMode: Value(line.unitMode.dbValue),
                  unitLabel: line.unitLabel,
                  boriCount: Value(line.boriCount),
                  quantityMilli: Value(line.quantityMilli),
                  grossWeightGrams: line.grossWeightGrams,
                  kaatTareGrams: Value(line.kaatTareGrams),
                  netWeightGrams: line.netWeightGrams,
                  ratePaisa: line.ratePaisa,
                  rateUnitGrams: Value(line.rateUnitGrams),
                  lineTotalPaisa: line.lineTotalPaisa,
                  createdAt: Value(now),
                ),
              );

          final signedBori = isSale ? -line.boriCount : line.boriCount;
          final signedGrams =
              isSale ? -line.netWeightGrams : line.netWeightGrams;

          await _db.into(_db.stockMovements).insert(
                StockMovementsCompanion.insert(
                  id: Value(generateUuidV7()),
                  godownId: line.godown.id,
                  commodityId: line.commodity.id,
                  partyId: Value(partyId),
                  voucherId: Value(invoiceId),
                  movementType: isSale ? 'sale_out' : 'purchase_in',
                  boriDelta: Value(signedBori),
                  weightGramsDelta: signedGrams,
                  ratePerMunPaisa: Value(line.equivalentRatePerMunPaisa),
                  notes: Value('$invoiceNumber • ${line.unitLabel}'),
                  occurredAt: Value(snapshot.invoiceDate),
                  createdAt: Value(now),
                ),
              );

          if (line.trackBardana && line.bardanaQty > 0) {
            await _db.into(_db.bardanaMovements).insert(
                  BardanaMovementsCompanion.insert(
                    id: Value(generateUuidV7()),
                    partyId: partyId,
                    godownId: Value(line.godown.id),
                    invoiceId: Value(invoiceId),
                    commodityId: Value(line.commodity.id),
                    packingId: Value(line.packing?.id),
                    bardanaType: line.bardanaType,
                    quantityDelta: isSale ? -line.bardanaQty : line.bardanaQty,
                    movementType: isSale ? 'sale_out' : 'purchase_in',
                    notes: Value('$invoiceNumber • ${line.commodity.name}'),
                    occurredAt: Value(snapshot.invoiceDate),
                    createdAt: Value(now),
                  ),
                );
          }
        }

        // 4. Insert KhataEntries (invoice obligation + optional immediate payment)
        await _db.into(_db.khataEntries).insert(
              KhataEntriesCompanion.insert(
                id: Value(generateUuidV7()),
                partyId: partyId,
                invoiceId: Value(invoiceId),
                entryType: isSale ? 'sale_debit' : 'purchase_credit',
                debitPaisa: Value(isSale ? netTotal : 0),
                creditPaisa: Value(isSale ? 0 : netTotal),
                paymentMethod: const Value('credit'),
                description: Value(
                  '$invoiceNumber (${snapshot.mode.dbValue} ${snapshot.transactionType.dbValue})',
                ),
                entryDate: Value(snapshot.invoiceDate),
                createdAt: Value(now),
              ),
            );

        if (paid > 0) {
          await _db.into(_db.khataEntries).insert(
                KhataEntriesCompanion.insert(
                  id: Value(generateUuidV7()),
                  partyId: partyId,
                  invoiceId: Value(invoiceId),
                  entryType: isSale ? 'receipt_credit' : 'payment_debit',
                  debitPaisa: Value(isSale ? 0 : paid),
                  creditPaisa: Value(isSale ? paid : 0),
                  paymentMethod: Value(snapshot.paymentMethod.dbValue),
                  description: Value('Settlement on $invoiceNumber'),
                  entryDate: Value(snapshot.invoiceDate),
                  createdAt: Value(now),
                ),
              );
        }

        result = PostedInvoiceResult(
          invoiceId: invoiceId,
          invoiceNumber: invoiceNumber,
          netTotalPaisa: netTotal,
          paidPaisa: paid,
        );
      });

      clearCart();
      return result;
    } finally {
      state = state.copyWith(isPosting: false);
    }
  }
}

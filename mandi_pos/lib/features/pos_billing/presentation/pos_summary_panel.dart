import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/mandi_math.dart';
import '../providers/pos_billing_providers.dart';

/// Shared summary, wholesale charges (Arhat, Mazdoori, Kiraya), payment, and
/// post-bill panel used in both the Desktop side dock and Mobile checkout sheet.
class PosSummaryPanel extends ConsumerStatefulWidget {
  const PosSummaryPanel({
    super.key,
    required this.paidFocusNode,
    required this.onPosted,
    this.isBottomSheet = false,
  });

  final FocusNode paidFocusNode;
  final ValueChanged<PostedInvoiceResult> onPosted;
  final bool isBottomSheet;

  @override
  ConsumerState<PosSummaryPanel> createState() => _PosSummaryPanelState();
}

class _PosSummaryPanelState extends ConsumerState<PosSummaryPanel> {
  final _arhatPctController = TextEditingController();
  final _mazdooriController = TextEditingController();
  final _kirayaController = TextEditingController();
  final _discountController = TextEditingController();
  final _paidController = TextEditingController();
  final _notesController = TextEditingController();

  bool _syncingControllers = false;

  @override
  void dispose() {
    _arhatPctController.dispose();
    _mazdooriController.dispose();
    _kirayaController.dispose();
    _discountController.dispose();
    _paidController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _syncFromState(PosBillState bill) {
    _syncingControllers = true;
    try {
      final expectedArhat = bill.arhatCommissionBps == 0
          ? ''
          : (bill.arhatCommissionBps / 100).toStringAsFixed(2);
      if (_arhatPctController.text != expectedArhat &&
          !FocusScope.of(context).hasFocus) {
        _arhatPctController.text = expectedArhat;
      }

      if (bill.lines.isEmpty &&
          bill.mazdooriPaisa == 0 &&
          bill.kirayaPaisa == 0 &&
          bill.discountPaisa == 0 &&
          bill.paidPaisa == 0) {
        _mazdooriController.clear();
        _kirayaController.clear();
        _discountController.clear();
        _paidController.clear();
        _notesController.clear();
      }
    } finally {
      _syncingControllers = false;
    }
  }

  int _parseRupeesOrZero(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    try {
      final p = MandiMath.rupeesToPaisa(trimmed);
      return p < 0 ? 0 : p;
    } on FormatException {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bill = ref.watch(posBillingControllerProvider);
    final controller = ref.read(posBillingControllerProvider.notifier);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final partyBalanceAsync = bill.selectedPartyId != null
        ? ref.watch(partyBalanceByIdProvider(bill.selectedPartyId!))
        : const AsyncValue<PartyBalanceSummary?>.data(null);
    final partyBalance = partyBalanceAsync.valueOrNull;

    ref.listen<PosBillState>(posBillingControllerProvider, (prev, next) {
      if (prev != null &&
          prev.lines.isNotEmpty &&
          next.lines.isEmpty &&
          next.paidPaisa == 0) {
        _syncFromState(next);
      }
    });

    final isWholesale = bill.mode == PosBillingMode.wholesale;
    final isSale = bill.transactionType == PosTransactionType.sale;
    final currentPartyBal = partyBalance?.currentBalancePaisa ?? 0;
    final projectedBalance = currentPartyBal + bill.khataDeltaPaisa;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        border: widget.isBottomSheet
            ? null
            : Border(left: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    isWholesale ? 'Wholesale Bill Summary' : 'Retail Checkout',
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${bill.lines.length} line(s)',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _SummaryRow(
              label: 'Subtotal (${MandiMath.gramsToMunKg(bill.totalNetWeightGrams).format()})',
              value: MandiMath.formatPaisa(bill.subtotalPaisa),
            ),
            if (isWholesale) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _arhatPctController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Arhat (%)',
                        hintText: bill.arhatCommissionBps > 0
                            ? (bill.arhatCommissionBps / 100).toStringAsFixed(2)
                            : '0.00',
                        isDense: true,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (v) {
                        if (_syncingControllers) return;
                        controller.setArhatBps(_parseRupeesOrZero(v));
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${isSale ? '+' : '-'} ${MandiMath.formatPaisa(bill.arhatCommissionPaisa)}',
                      textAlign: TextAlign.right,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _mazdooriController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Mazdoori (Rs.)',
                        hintText: '0',
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) {
                        if (_syncingControllers) return;
                        controller.setMazdooriPaisa(_parseRupeesOrZero(v));
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _kirayaController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Kiraya (Rs.)',
                        hintText: '0',
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (v) {
                        if (_syncingControllers) return;
                        controller.setKirayaPaisa(_parseRupeesOrZero(v));
                      },
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            TextField(
              controller: _discountController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Discount (Rs.)',
                hintText: '0',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                if (_syncingControllers) return;
                controller.setDiscountPaisa(_parseRupeesOrZero(v));
              },
            ),
            const Divider(height: 22),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      isSale ? 'Net Receivable' : 'Net Payable',
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        MandiMath.formatPaisa(bill.netTotalPaisa),
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: scheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (bill.totalBardanaQty > 0) ...[
              const SizedBox(height: 8),
              _SummaryRow(
                label: 'Bardana (${isSale ? 'Outward' : 'Inward'})',
                value: '${bill.totalBardanaQty} Bag(s)',
              ),
            ],
            if (partyBalance != null) ...[
              const SizedBox(height: 6),
              _SummaryRow(
                label: 'Prev. Khata',
                value: _formatSignedKhata(currentPartyBal),
              ),
              _SummaryRow(
                label: 'Projected Khata',
                value: _formatSignedKhata(projectedBalance),
              ),
            ],
            const Divider(height: 22),
            TextField(
              controller: _paidController,
              focusNode: widget.paidFocusNode,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Paid Now (Rs.)',
                hintText: '0.00',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              onChanged: (v) {
                if (_syncingControllers) return;
                controller.setPaidPaisa(_parseRupeesOrZero(v));
              },
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ActionChip(
                  label: const Text('Full Cash'),
                  onPressed: () {
                    controller.payFullCash();
                    _paidController.text = MandiMath.formatPaisa(
                      bill.netTotalPaisa,
                      currencySymbol: '',
                      useThousandsSeparator: false,
                    );
                  },
                ),
                ActionChip(
                  label: const Text('Credit (0)'),
                  onPressed: () {
                    controller.setCreditZero();
                    _paidController.text = '0';
                  },
                ),
                ActionChip(
                  label: const Text('50%'),
                  onPressed: () {
                    final half = bill.netTotalPaisa ~/ 2;
                    controller.setPaidPaisa(half);
                    _paidController.text = MandiMath.formatPaisa(
                      half,
                      currencySymbol: '',
                      useThousandsSeparator: false,
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<PosPaymentMethod>(
              initialValue: bill.paymentMethod,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Payment Method',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              items: [
                for (final m in PosPaymentMethod.values)
                  DropdownMenuItem(
                    value: m,
                    child: Text(m.label, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (val) {
                if (val != null) {
                  controller.setPaymentMethod(val);
                  if (val == PosPaymentMethod.credit) {
                    _paidController.text = '0';
                  }
                }
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Gate Pass / Vehicle / Notes',
                isDense: true,
                border: OutlineInputBorder(),
              ),
              onChanged: controller.setNotes,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: bill.lines.isEmpty || bill.isPosting
                        ? null
                        : () {
                            controller.clearCart();
                            _syncFromState(ref.read(posBillingControllerProvider));
                          },
                    child: const Text('Clear'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: bill.isPosting ||
                            bill.lines.isEmpty ||
                            bill.selectedPartyId == null
                        ? null
                        : () => _handlePost(context),
                    icon: const Icon(Icons.check_circle_outline),
                    label: Text(
                      bill.isPosting ? 'Posting...' : 'Post Bill (F9)',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePost(BuildContext context) async {
    try {
      final result =
          await ref.read(posBillingControllerProvider.notifier).postInvoice();
      if (!mounted) return;
      _arhatPctController.clear();
      _mazdooriController.clear();
      _kirayaController.clear();
      _discountController.clear();
      _paidController.clear();
      _notesController.clear();
      widget.onPosted(result);
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  String _formatSignedKhata(int paisa) {
    if (paisa == 0) return 'Settled';
    final prefix = paisa > 0 ? 'Rec ' : 'Pay ';
    return '$prefix${MandiMath.formatPaisa(paisa.abs())}';
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

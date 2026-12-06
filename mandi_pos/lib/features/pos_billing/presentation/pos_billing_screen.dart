import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/mandi_math.dart';
import '../providers/pos_billing_providers.dart';
import 'pos_summary_panel.dart';

/// Responsive POS Billing screen:
/// - **Desktop (>= 960px)**: Split-pane layout with keyboard shortcuts
///   (`F2` Search, `F3` Party, `F4` Mode, `F8` Paid, `F9` Post).
/// - **Mobile/Touch (< 960px)**: Touch-optimized cards, large controls, and
///   sticky checkout bar opening the summary sheet.
class PosBillingScreen extends ConsumerStatefulWidget {
  const PosBillingScreen({super.key});

  @override
  ConsumerState<PosBillingScreen> createState() => _PosBillingScreenState();
}

class _PosBillingScreenState extends ConsumerState<PosBillingScreen> {
  final _productSearchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  final _partyFocusNode = FocusNode();
  final _boriFocusNode = FocusNode();
  final _grossWeightFocusNode = FocusNode();
  final _kaatPerBoriFocusNode = FocusNode();
  final _extraKaatFocusNode = FocusNode();
  final _rateFocusNode = FocusNode();
  final _retailQtyFocusNode = FocusNode();
  final _paidFocusNode = FocusNode();

  final _boriController = TextEditingController();
  final _grossWeightController = TextEditingController();
  final _kaatPerBoriController = TextEditingController();
  final _extraKaatController = TextEditingController();
  final _rateController = TextEditingController();
  final _retailQtyController = TextEditingController(text: '1');
  final _bardanaQtyController = TextEditingController();

  String _productQuery = '';
  ProductWithPackings? _selectedProduct;
  ProductPacking? _selectedPacking;
  bool _trackBardana = true;
  bool _grossManuallyEdited = false;

  @override
  void dispose() {
    _productSearchController.dispose();
    _searchFocusNode.dispose();
    _partyFocusNode.dispose();
    _boriFocusNode.dispose();
    _grossWeightFocusNode.dispose();
    _kaatPerBoriFocusNode.dispose();
    _extraKaatFocusNode.dispose();
    _rateFocusNode.dispose();
    _retailQtyFocusNode.dispose();
    _paidFocusNode.dispose();
    _boriController.dispose();
    _grossWeightController.dispose();
    _kaatPerBoriController.dispose();
    _extraKaatController.dispose();
    _rateController.dispose();
    _retailQtyController.dispose();
    _bardanaQtyController.dispose();
    super.dispose();
  }

  void _selectProduct(
    ProductWithPackings item,
    PosBillingMode mode,
  ) {
    final packing = item.defaultPacking;
    setState(() {
      _selectedProduct = item;
      _selectedPacking = packing;
      _grossManuallyEdited = false;
      _boriController.text = mode == PosBillingMode.wholesale ? '1' : '';
      _extraKaatController.clear();
      _retailQtyController.text = '1';

      if (mode == PosBillingMode.wholesale) {
        final ratePaisa = item.product.defaultRatePerMunPaisa;
        _rateController.text = ratePaisa > 0
            ? MandiMath.formatPaisa(
                ratePaisa,
                currencySymbol: '',
                useThousandsSeparator: false,
              )
            : '';
        final tare = packing?.tareGrams ?? item.product.defaultTareGramsPerBori;
        _kaatPerBoriController.text = tare > 0 ? tare.toString() : '0';
        final weightGrams = packing?.weightGrams ?? item.product.defaultGramsPerBori;
        _grossWeightController.text = MandiMath.formatGramsNumber(weightGrams);
        _bardanaQtyController.text = '1';
        _trackBardana = true;
      } else {
        final unitRate = packing != null
            ? item.effectiveRatePaisa(packing)
            : MandiMath.perMunRateToPerKgRate(
                item.product.defaultRatePerMunPaisa,
              );
        _rateController.text = unitRate > 0
            ? MandiMath.formatPaisa(
                unitRate,
                currencySymbol: '',
                useThousandsSeparator: false,
              )
            : '';
      }
    });

    if (mode == PosBillingMode.wholesale) {
      _boriFocusNode.requestFocus();
    } else {
      _retailQtyFocusNode.requestFocus();
    }
  }

  void _onPackingChanged(ProductPacking packing, PosBillingMode mode) {
    final product = _selectedProduct;
    if (product == null) return;
    setState(() {
      _selectedPacking = packing;
      if (mode == PosBillingMode.wholesale) {
        final tare = packing.tareGrams;
        _kaatPerBoriController.text = tare.toString();
        if (!_grossManuallyEdited) {
          final bori = int.tryParse(_boriController.text.trim()) ?? 0;
          if (bori > 0) {
            _grossWeightController.text =
                MandiMath.formatGramsNumber(bori * packing.weightGrams);
          }
        }
      } else {
        final unitRate = product.effectiveRatePaisa(packing);
        _rateController.text = unitRate > 0
            ? MandiMath.formatPaisa(
                unitRate,
                currencySymbol: '',
                useThousandsSeparator: false,
              )
            : '';
      }
    });
  }

  void _recalculateGrossFromBori() {
    if (_grossManuallyEdited) return;
    final bori = int.tryParse(_boriController.text.trim()) ?? 0;
    final perBoriGrams = _selectedPacking?.weightGrams ??
        _selectedProduct?.product.defaultGramsPerBori ??
        MandiMath.defaultGramsPerBori;
    if (bori > 0) {
      _grossWeightController.text =
          MandiMath.formatGramsNumber(bori * perBoriGrams);
    }
    _bardanaQtyController.text = bori.toString();
    setState(() {});
  }

  int _computePreviewGrossGrams() {
    try {
      final text = _grossWeightController.text.trim();
      if (text.isEmpty) return 0;
      return MandiMath.kgStringToGrams(text);
    } on FormatException {
      return 0;
    }
  }

  int _computePreviewKaatGrams() {
    final bori = int.tryParse(_boriController.text.trim()) ?? 0;
    final perBori = int.tryParse(_kaatPerBoriController.text.trim()) ?? 0;
    final extra = int.tryParse(_extraKaatController.text.trim()) ?? 0;
    return (bori * (perBori < 0 ? 0 : perBori)) + (extra < 0 ? 0 : extra);
  }

  int _computePreviewRatePaisa() {
    try {
      final text = _rateController.text.trim();
      if (text.isEmpty) return 0;
      return MandiMath.rupeesToPaisa(text);
    } on FormatException {
      return 0;
    }
  }

  void _addLineToBill(List<Godown> godowns) {
    final product = _selectedProduct;
    if (product == null) {
      _showError('Select a product first.');
      return;
    }
    final bill = ref.read(posBillingControllerProvider);
    final godownId = bill.selectedGodownId ?? godowns.firstOrNull?.id;
    final godown = godowns.where((g) => g.id == godownId).firstOrNull;
    if (godown == null) {
      _showError('Create and select a Godown first.');
      return;
    }

    final controller = ref.read(posBillingControllerProvider.notifier);

    try {
      if (bill.mode == PosBillingMode.wholesale) {
        final bori = int.tryParse(_boriController.text.trim()) ?? 0;
        final gross = _computePreviewGrossGrams();
        final kaat = _computePreviewKaatGrams();
        final ratePerMun = _computePreviewRatePaisa();
        final bardanaOverride =
            int.tryParse(_bardanaQtyController.text.trim());

        controller.addWholesaleLine(
          productWithPackings: product,
          packing: _selectedPacking,
          godown: godown,
          boriCount: bori,
          grossWeightGrams: gross,
          kaatTareGrams: kaat,
          ratePerMunPaisa: ratePerMun,
          trackBardana: _trackBardana,
          bardanaQtyOverride: bardanaOverride,
        );
      } else {
        final qtyMilli =
            MandiMath.kgStringToGrams(_retailQtyController.text.trim());
        final unitRate = _computePreviewRatePaisa();
        controller.addRetailLine(
          productWithPackings: product,
          packing: _selectedPacking,
          godown: godown,
          quantityMilli: qtyMilli,
          ratePerUnitPaisa: unitRate,
        );
      }

      setState(() {
        _selectedProduct = null;
        _selectedPacking = null;
        _boriController.clear();
        _grossWeightController.clear();
        _kaatPerBoriController.clear();
        _extraKaatController.clear();
        _rateController.clear();
        _retailQtyController.text = '1';
        _bardanaQtyController.clear();
        _grossManuallyEdited = false;
      });
      _searchFocusNode.requestFocus();
    } catch (e) {
      _showError(e.toString());
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  void _onInvoicePosted(PostedInvoiceResult result) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Posted ${result.invoiceNumber} • ${MandiMath.formatPaisa(result.netTotalPaisa)}',
        ),
      ),
    );
  }

  Future<void> _postFromShortcut() async {
    final bill = ref.read(posBillingControllerProvider);
    if (bill.isPosting || bill.lines.isEmpty || bill.selectedPartyId == null) {
      _showError('Select a party and add at least one line item first.');
      return;
    }
    try {
      final result =
          await ref.read(posBillingControllerProvider.notifier).postInvoice();
      _onInvoicePosted(result);
    } catch (e) {
      _showError(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final bill = ref.watch(posBillingControllerProvider);
    final controller = ref.read(posBillingControllerProvider.notifier);

    final godowns =
        ref.watch(posActiveGodownsProvider).valueOrNull ?? const <Godown>[];
    final products = ref.watch(posActiveProductsProvider).valueOrNull ??
        const <ProductWithPackings>[];
    final parties = ref.watch(posActivePartiesProvider).valueOrNull ??
        const <PartyBalanceSummary>[];

    // Auto-select first active godown once loaded if none chosen yet.
    if (bill.selectedGodownId == null && godowns.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            ref.read(posBillingControllerProvider).selectedGodownId == null) {
          controller.setGodown(godowns.first.id);
        }
      });
    }

    final activeGodownId = bill.selectedGodownId ?? godowns.firstOrNull?.id;
    final stockLines = activeGodownId != null
        ? (ref
                .watch(
                  godownStockProvider((
                    godownId: activeGodownId,
                    commodityId: null,
                    includeZeroStock: false,
                  )),
                )
                .valueOrNull ??
            const <GodownStockSummary>[])
        : const <GodownStockSummary>[];

    final stockByCommodity = <String, GodownStockSummary>{
      for (final s in stockLines) s.commodityId: s,
    };

    final filteredProducts = products.where((item) {
      if (_productQuery.trim().isEmpty) return true;
      final q = _productQuery.trim().toLowerCase();
      return item.product.name.toLowerCase().contains(q) ||
          (item.product.urduName?.toLowerCase().contains(q) ?? false) ||
          (item.product.sku?.toLowerCase().contains(q) ?? false);
    }).toList();

    final isDesktop = MediaQuery.sizeOf(context).width >= 960;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.f2): () =>
            _searchFocusNode.requestFocus(),
        const SingleActivator(LogicalKeyboardKey.f3): () =>
            _partyFocusNode.requestFocus(),
        const SingleActivator(LogicalKeyboardKey.f4): () {
          final next = bill.mode == PosBillingMode.wholesale
              ? PosBillingMode.retail
              : PosBillingMode.wholesale;
          controller.setMode(next);
        },
        const SingleActivator(LogicalKeyboardKey.f8): () =>
            _paidFocusNode.requestFocus(),
        const SingleActivator(LogicalKeyboardKey.f9): _postFromShortcut,
        const SingleActivator(LogicalKeyboardKey.enter, control: true):
            _postFromShortcut,
      },
      child: Focus(
        autofocus: true,
        child: Column(
          children: [
            Expanded(
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _buildWorkspacePane(
                            context: context,
                            bill: bill,
                            controller: controller,
                            godowns: godowns,
                            parties: parties,
                            products: filteredProducts,
                            stockByCommodity: stockByCommodity,
                            activeGodownId: activeGodownId,
                            isDesktop: true,
                          ),
                        ),
                        SizedBox(
                          width: 390,
                          child: PosSummaryPanel(
                            paidFocusNode: _paidFocusNode,
                            onPosted: _onInvoicePosted,
                          ),
                        ),
                      ],
                    )
                  : _buildWorkspacePane(
                      context: context,
                      bill: bill,
                      controller: controller,
                      godowns: godowns,
                      parties: parties,
                      products: filteredProducts,
                      stockByCommodity: stockByCommodity,
                      activeGodownId: activeGodownId,
                      isDesktop: false,
                    ),
            ),
            if (isDesktop)
              _DesktopShortcutFooter()
            else
              _MobileStickyCheckoutBar(
                bill: bill,
                onOpenCheckout: () => _openMobileCheckoutSheet(context),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkspacePane({
    required BuildContext context,
    required PosBillState bill,
    required PosBillingController controller,
    required List<Godown> godowns,
    required List<PartyBalanceSummary> parties,
    required List<ProductWithPackings> products,
    required Map<String, GodownStockSummary> stockByCommodity,
    required String? activeGodownId,
    required bool isDesktop,
  }) {
    final theme = Theme.of(context);
    final isWholesale = bill.mode == PosBillingMode.wholesale;

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        // 1. Mode + Transaction Type + Party + Godown Header
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SegmentedButton<PosBillingMode>(
              segments: [
                for (final m in PosBillingMode.values)
                  ButtonSegment(value: m, label: Text(m.label)),
              ],
              selected: {bill.mode},
              onSelectionChanged: (sel) {
                controller.setMode(sel.first);
                if (_selectedProduct != null) {
                  _selectProduct(_selectedProduct!, sel.first);
                }
              },
            ),
            SegmentedButton<PosTransactionType>(
              segments: [
                for (final t in PosTransactionType.values)
                  ButtonSegment(value: t, label: Text(t.label)),
              ],
              selected: {bill.transactionType},
              onSelectionChanged: (sel) =>
                  controller.setTransactionType(sel.first),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownButtonFormField<String>(
                focusNode: _partyFocusNode,
                initialValue:
                    parties.any((p) => p.partyId == bill.selectedPartyId)
                        ? bill.selectedPartyId
                        : null,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Party (Customer / Farmer / Mill) *',
                  prefixIcon: Icon(Icons.person_outline),
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final p in parties)
                    DropdownMenuItem(
                      value: p.partyId,
                      child: Text(
                        p.urduName != null
                            ? '${p.partyName} • ${p.urduName}'
                            : p.partyName,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: controller.setParty,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                initialValue:
                    godowns.any((g) => g.id == activeGodownId)
                        ? activeGodownId
                        : null,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Godown *',
                  prefixIcon: Icon(Icons.warehouse_outlined),
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final g in godowns)
                    DropdownMenuItem(
                      value: g.id,
                      child: Text(g.name, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: controller.setGodown,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // 2. Product Search & Quick-Pick Cards
        TextField(
          controller: _productSearchController,
          focusNode: _searchFocusNode,
          decoration: InputDecoration(
            labelText: 'Search Commodity (F2)',
            hintText: 'English, Urdu, or SKU...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _productQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _productSearchController.clear();
                      setState(() => _productQuery = '');
                    },
                  )
                : null,
            isDense: true,
            border: const OutlineInputBorder(),
          ),
          onChanged: (v) => setState(() => _productQuery = v),
        ),
        const SizedBox(height: 8),
        if (products.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'No active products found. Add commodities in the Products tab.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          SizedBox(
            height: isDesktop ? 84 : 96,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = products[index];
                final isSelected = _selectedProduct?.product.id == item.product.id;
                final stock = stockByCommodity[item.product.id];
                return _ProductQuickCard(
                  item: item,
                  stock: stock,
                  selected: isSelected,
                  onTap: () => _selectProduct(item, bill.mode),
                );
              },
            ),
          ),

        // 3. Line Entry Form (Wholesale vs Retail)
        if (_selectedProduct != null) ...[
          const SizedBox(height: 12),
          Card(
            color: theme.colorScheme.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: isWholesale
                  ? _buildWholesaleEntryPanel(context, godowns)
                  : _buildRetailEntryPanel(context, godowns),
            ),
          ),
        ],

        // 4. Current Bill Lines
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              'Bill Items (${bill.lines.length})',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            if (bill.lines.isNotEmpty)
              Text(
                'Net: ${MandiMath.gramsToMunKg(bill.totalNetWeightGrams).format()} • ${MandiMath.formatPaisa(bill.subtotalPaisa)}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (bill.lines.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Center(
              child: Text(
                'Tap a commodity above to weigh & add lines to this bill.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          for (final line in bill.lines)
            _BillLineCard(
              line: line,
              onRemove: () => controller.removeLine(line.id),
            ),
      ],
    );
  }

  Widget _buildWholesaleEntryPanel(BuildContext context, List<Godown> godowns) {
    final item = _selectedProduct!;
    final theme = Theme.of(context);
    final gross = _computePreviewGrossGrams();
    final kaat = _computePreviewKaatGrams();
    final net = gross > kaat ? gross - kaat : 0;
    final rate = _computePreviewRatePaisa();
    final previewAmount = net > 0
        ? MandiMath.amountFromPerMunRate(
            weightGrams: net,
            ratePerMunPaisa: rate,
            gramsPerMun: item.product.defaultGramsPerMun,
          )
        : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${item.product.name}${item.product.urduName != null ? ' • ${item.product.urduName}' : ''}',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => setState(() => _selectedProduct = null),
            ),
          ],
        ),
        if (item.packings.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final p in item.packings)
                ChoiceChip(
                  label: Text(p.unitName),
                  selected: _selectedPacking?.id == p.id,
                  onSelected: (_) =>
                      _onPackingChanged(p, PosBillingMode.wholesale),
                ),
            ],
          ),
        ],
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SizedBox(
              width: 110,
              child: TextField(
                controller: _boriController,
                focusNode: _boriFocusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Bori Qty',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => _recalculateGrossFromBori(),
                onSubmitted: (_) => _grossWeightFocusNode.requestFocus(),
              ),
            ),
            SizedBox(
              width: 140,
              child: TextField(
                controller: _grossWeightController,
                focusNode: _grossWeightFocusNode,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Gross Wt (Kg)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() => _grossManuallyEdited = true),
                onSubmitted: (_) => _kaatPerBoriFocusNode.requestFocus(),
              ),
            ),
            SizedBox(
              width: 130,
              child: TextField(
                controller: _kaatPerBoriController,
                focusNode: _kaatPerBoriFocusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Kaat / Bori (g)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _extraKaatFocusNode.requestFocus(),
              ),
            ),
            SizedBox(
              width: 130,
              child: TextField(
                controller: _extraKaatController,
                focusNode: _extraKaatFocusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Extra Kaat (g)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _rateFocusNode.requestFocus(),
              ),
            ),
            SizedBox(
              width: 145,
              child: TextField(
                controller: _rateController,
                focusNode: _rateFocusNode,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Rate / Mun (Rs.)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _addLineToBill(godowns),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: _trackBardana,
                  onChanged: (v) => setState(() => _trackBardana = v ?? true),
                ),
                const Text('Track Bardana'),
              ],
            ),
            if (_trackBardana)
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _bardanaQtyController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Bags',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            Text(
              'Net: ${MandiMath.gramsToMunKg(net, gramsPerMun: item.product.defaultGramsPerMun).format()} '
              '(${MandiMath.formatGramsAsKg(net)}) • ${MandiMath.formatPaisa(previewAmount)}',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
              ),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size(128, 48),
              ),
              onPressed: () => _addLineToBill(godowns),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Add Line'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRetailEntryPanel(BuildContext context, List<Godown> godowns) {
    final item = _selectedProduct!;
    final theme = Theme.of(context);
    int qtyMilli = 0;
    try {
      qtyMilli = MandiMath.kgStringToGrams(_retailQtyController.text.trim());
    } on FormatException {
      qtyMilli = 0;
    }
    final rate = _computePreviewRatePaisa();
    final previewAmount = qtyMilli > 0
        ? MandiMath.roundDivision(
            BigInt.from(qtyMilli) * BigInt.from(rate),
            BigInt.from(1000),
          )
        : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${item.product.name}${item.product.urduName != null ? ' • ${item.product.urduName}' : ''}',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => setState(() => _selectedProduct = null),
            ),
          ],
        ),
        if (item.packings.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final p in item.packings)
                ChoiceChip(
                  label: Text(p.unitName),
                  selected: _selectedPacking?.id == p.id,
                  onSelected: (_) =>
                      _onPackingChanged(p, PosBillingMode.retail),
                ),
            ],
          ),
        ],
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Touch-friendly - / + stepper + keyboard text box
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton.filledTonal(
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  onPressed: () {
                    final current =
                        double.tryParse(_retailQtyController.text.trim()) ?? 1;
                    final next = current > 1 ? current - 1 : 1;
                    _retailQtyController.text =
                        next % 1 == 0 ? next.toInt().toString() : '$next';
                    setState(() {});
                  },
                  icon: const Icon(Icons.remove),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: 96,
                  child: TextField(
                    controller: _retailQtyController,
                    focusNode: _retailQtyFocusNode,
                    textAlign: TextAlign.center,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Qty',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (_) => _rateFocusNode.requestFocus(),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton.filledTonal(
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  onPressed: () {
                    final current =
                        double.tryParse(_retailQtyController.text.trim()) ?? 0;
                    final next = current + 1;
                    _retailQtyController.text =
                        next % 1 == 0 ? next.toInt().toString() : '$next';
                    setState(() {});
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            SizedBox(
              width: 150,
              child: TextField(
                controller: _rateController,
                focusNode: _rateFocusNode,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText:
                      'Rate / ${_selectedPacking?.unitName ?? 'Kg'} (Rs.)',
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _addLineToBill(godowns),
              ),
            ),
            Text(
              'Total: ${MandiMath.formatPaisa(previewAmount)}',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
              ),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                minimumSize: const Size(128, 48),
              ),
              onPressed: () => _addLineToBill(godowns),
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Add Line'),
            ),
          ],
        ),
      ],
    );
  }

  void _openMobileCheckoutSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(ctx).bottom,
        ),
        child: PosSummaryPanel(
          paidFocusNode: _paidFocusNode,
          isBottomSheet: true,
          onPosted: (res) {
            Navigator.of(ctx).pop();
            _onInvoicePosted(res);
          },
        ),
      ),
    );
  }
}

class _ProductQuickCard extends StatelessWidget {
  const _ProductQuickCard({
    required this.item,
    required this.stock,
    required this.selected,
    required this.onTap,
  });

  final ProductWithPackings item;
  final GodownStockSummary? stock;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final stockText = stock == null
        ? '0 stock'
        : '${stock!.munWeight.format()} • ${stock!.totalBori} Bori';

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        width: 180,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? scheme.primaryContainer : scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              item.product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            if (item.product.urduName != null)
              Text(
                item.product.urduName!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.primary,
                ),
              ),
            const SizedBox(height: 2),
            Text(
              stockText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BillLineCard extends StatelessWidget {
  const _BillLineCard({
    required this.line,
    required this.onRemove,
  });

  final PosCartLine line;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWholesale = line.unitMode == PosBillingMode.wholesale;
    final qtyInfo = isWholesale
        ? '${line.boriCount} Bori • Gross ${MandiMath.formatGramsAsKg(line.grossWeightGrams)}'
            '${line.kaatTareGrams > 0 ? ' - Kaat ${line.kaatTareGrams}g' : ''}'
            ' = ${MandiMath.gramsToMunKg(line.netWeightGrams, gramsPerMun: line.commodity.defaultGramsPerMun).format()}'
        : '${MandiMath.formatGramsNumber(line.quantityMilli)} × ${line.unitLabel} '
            '(${MandiMath.formatGramsAsKg(line.netWeightGrams)})';

    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        title: Text(
          '${line.commodity.name}'
          '${line.commodity.urduName != null ? ' • ${line.commodity.urduName}' : ''}',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(
          '$qtyInfo\nGodown: ${line.godown.name} • Rate: ${MandiMath.formatPaisa(line.ratePaisa)}',
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              MandiMath.formatPaisa(line.lineTotalPaisa),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopShortcutFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Text(
        'Shortcuts: F2 Search Product  •  F3 Select Party  •  F4 Wholesale/Retail  •  F8 Paid Amount  •  F9 / Ctrl+Enter Post Bill',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
      ),
    );
  }
}

class _MobileStickyCheckoutBar extends StatelessWidget {
  const _MobileStickyCheckoutBar({
    required this.bill,
    required this.onOpenCheckout,
  });

  final PosBillState bill;
  final VoidCallback onOpenCheckout;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${bill.lines.length} item(s) • ${MandiMath.gramsToMunKg(bill.totalNetWeightGrams).format()}',
                  style: theme.textTheme.labelMedium,
                ),
                Text(
                  MandiMath.formatPaisa(bill.netTotalPaisa),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size(150, 48),
            ),
            onPressed: onOpenCheckout,
            icon: const Icon(Icons.receipt_long),
            label: const Text('Checkout'),
          ),
        ],
      ),
    );
  }
}

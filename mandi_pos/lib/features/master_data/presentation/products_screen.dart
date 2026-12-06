import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/mandi_math.dart';
import '../providers/master_data_providers.dart';
import 'master_data_widgets.dart';

/// Master Data screen for Products (Commodities) with English + Urdu names
/// and multi-unit packings (100kg Bori, 50kg Katta, 40kg Mun, 1kg Retail, etc.).
class ProductsScreen extends ConsumerWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsWithPackingsStreamProvider);
    final activeOnly = ref.watch(productActiveOnlyProvider);

    return Column(
      children: [
        MasterDataToolbar(
          searchHint: 'Search product English name, Urdu name, or SKU...',
          onSearchChanged: (value) =>
              ref.read(productSearchQueryProvider.notifier).state = value,
          activeOnly: activeOnly,
          onActiveOnlyChanged: (value) =>
              ref.read(productActiveOnlyProvider.notifier).state = value,
          addButtonLabel: 'Add Product',
          onAddPressed: () => _openProductDialog(context),
        ),
        Expanded(
          child: productsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) =>
                Center(child: Text('Error loading products: $err')),
            data: (items) {
              if (items.isEmpty) {
                return MasterEmptyState(
                  icon: Icons.grain,
                  title: 'No products found',
                  subtitle:
                      'Add Mandi commodities with Urdu + English names and multi-unit packings (100kg Bori, 50kg Katta, 40kg Mun, 1kg Retail).',
                  actionLabel: 'Add Product',
                  onAction: () => _openProductDialog(context),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _ProductCard(
                    item: item,
                    onEdit: () => _openProductDialog(context, existing: item),
                    onToggleActive: () => _toggleActive(context, ref, item),
                    onDelete: () => _deleteProduct(context, ref, item),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openProductDialog(
    BuildContext context, {
    ProductWithPackings? existing,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _ProductFormDialog(existing: existing),
    );
  }

  Future<void> _toggleActive(
    BuildContext context,
    WidgetRef ref,
    ProductWithPackings item,
  ) async {
    try {
      await ref.read(masterDataControllerProvider).setProductActive(
            id: item.product.id,
            isActive: !item.product.isActive,
          );
    } catch (e) {
      if (context.mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    }
  }

  Future<void> _deleteProduct(
    BuildContext context,
    WidgetRef ref,
    ProductWithPackings item,
  ) async {
    try {
      await ref
          .read(masterDataControllerProvider)
          .deleteProductIfUnused(item.product.id);
      if (context.mounted) {
        showMasterSnackBar(context, 'Deleted "${item.product.name}".');
      }
    } catch (e) {
      if (context.mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    }
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.item,
    required this.onEdit,
    required this.onToggleActive,
    required this.onDelete,
  });

  final ProductWithPackings item;
  final VoidCallback onEdit;
  final VoidCallback onToggleActive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final product = item.product;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.grain),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            product.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (product.urduName != null)
                            Text(
                              product.urduName!,
                              textDirection: TextDirection.rtl,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          if (product.sku != null)
                            Chip(
                              label: Text(product.sku!),
                              visualDensity: VisualDensity.compact,
                            ),
                          ActiveStatusBadge(isActive: product.isActive),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rate/Mun (${MandiMath.formatGramsAsKg(product.defaultGramsPerMun)}): '
                        '${MandiMath.formatPaisa(product.defaultRatePerMunPaisa)}'
                        '  •  Commission: ${(product.defaultCommissionBps / 100).toStringAsFixed(2)}%',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (action) {
                    if (action == 'edit') onEdit();
                    if (action == 'toggle') onToggleActive();
                    if (action == 'delete') onDelete();
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(
                      value: 'toggle',
                      child: Text(product.isActive ? 'Deactivate' : 'Activate'),
                    ),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
            if (item.packings.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  for (final packing in item.packings)
                    _PackingChip(
                      packing: packing,
                      effectiveRatePaisa: item.effectiveRatePaisa(packing),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PackingChip extends StatelessWidget {
  const _PackingChip({
    required this.packing,
    required this.effectiveRatePaisa,
  });

  final ProductPacking packing;
  final int effectiveRatePaisa;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final weightLabel = MandiMath.formatGramsAsKg(packing.weightGrams);
    final rateText = effectiveRatePaisa > 0
        ? ' • ${MandiMath.formatPaisa(effectiveRatePaisa, includeDecimals: false)}'
        : '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: packing.isDefault
            ? scheme.secondaryContainer
            : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: packing.isDefault ? scheme.secondary : scheme.outlineVariant,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (packing.isDefault) ...[
            Icon(Icons.star, size: 14, color: scheme.onSecondaryContainer),
            const SizedBox(width: 4),
          ],
          Text(
            '${packing.unitName} ($weightLabel)$rateText',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight:
                      packing.isDefault ? FontWeight.w600 : FontWeight.w500,
                ),
          ),
          if (packing.urduUnitName != null) ...[
            const SizedBox(width: 6),
            Text(
              packing.urduUnitName!,
              textDirection: TextDirection.rtl,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.primary,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EditablePackingRow {
  _EditablePackingRow({
    required PackingDraft draft,
  })  : id = draft.id,
        unitCode = draft.unitCode,
        isDefault = draft.isDefault,
        unitNameController = TextEditingController(text: draft.unitName),
        urduUnitNameController =
            TextEditingController(text: draft.urduUnitName ?? ''),
        weightKgController = TextEditingController(
          text: MandiMath.formatGramsNumber(draft.weightGrams),
        ),
        tareGramsController = TextEditingController(
          text: draft.tareGrams == 0 ? '' : draft.tareGrams.toString(),
        ),
        rateRupeesController = TextEditingController(
          text: draft.ratePaisa > 0
              ? MandiMath.formatPaisa(
                  draft.ratePaisa,
                  currencySymbol: '',
                  useThousandsSeparator: false,
                )
              : '',
        );

  final String? id;
  final String unitCode;
  bool isDefault;
  final TextEditingController unitNameController;
  final TextEditingController urduUnitNameController;
  final TextEditingController weightKgController;
  final TextEditingController tareGramsController;
  final TextEditingController rateRupeesController;

  void dispose() {
    unitNameController.dispose();
    urduUnitNameController.dispose();
    weightKgController.dispose();
    tareGramsController.dispose();
    rateRupeesController.dispose();
  }
}

class _ProductFormDialog extends ConsumerStatefulWidget {
  const _ProductFormDialog({this.existing});

  final ProductWithPackings? existing;

  @override
  ConsumerState<_ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends ConsumerState<_ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _urduNameController;
  late final TextEditingController _skuController;
  late final TextEditingController _ratePerMunController;
  late final TextEditingController _commissionPctController;
  late final TextEditingController _kgPerMunController;
  late bool _isActive;
  late List<_EditablePackingRow> _packingRows;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final product = widget.existing?.product;
    _nameController = TextEditingController(text: product?.name ?? '');
    _urduNameController = TextEditingController(text: product?.urduName ?? '');
    _skuController = TextEditingController(text: product?.sku ?? '');
    _ratePerMunController = TextEditingController(
      text: product != null && product.defaultRatePerMunPaisa > 0
          ? MandiMath.formatPaisa(
              product.defaultRatePerMunPaisa,
              currencySymbol: '',
              useThousandsSeparator: false,
            )
          : '',
    );
    _commissionPctController = TextEditingController(
      text: product != null && product.defaultCommissionBps > 0
          ? (product.defaultCommissionBps / 100).toStringAsFixed(2)
          : '',
    );
    _kgPerMunController = TextEditingController(
      text: MandiMath.formatGramsNumber(
        product?.defaultGramsPerMun ?? MandiMath.defaultGramsPerMun,
      ),
    );
    _isActive = product?.isActive ?? true;

    final existingPackings = widget.existing?.packings ?? const [];
    final initialDrafts = existingPackings.isNotEmpty
        ? existingPackings.map(PackingDraft.fromPacking).toList()
        : (widget.existing == null
            ? PackingDraft.standardMandiPresets()
            : <PackingDraft>[]);
    _packingRows =
        initialDrafts.map((d) => _EditablePackingRow(draft: d)).toList();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urduNameController.dispose();
    _skuController.dispose();
    _ratePerMunController.dispose();
    _commissionPctController.dispose();
    _kgPerMunController.dispose();
    for (final row in _packingRows) {
      row.dispose();
    }
    super.dispose();
  }

  void _addPackingPreset(PackingDraft preset) {
    setState(() {
      final shouldDefault = _packingRows.isEmpty;
      _packingRows.add(
        _EditablePackingRow(draft: preset.copyWith(isDefault: shouldDefault)),
      );
    });
  }

  void _setDefaultRow(int index) {
    setState(() {
      for (var i = 0; i < _packingRows.length; i++) {
        _packingRows[i].isDefault = i == index;
      }
    });
  }

  void _removeRow(int index) {
    setState(() {
      final removed = _packingRows.removeAt(index);
      removed.dispose();
      if (_packingRows.isNotEmpty && !_packingRows.any((r) => r.isDefault)) {
        _packingRows.first.isDefault = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(isEdit ? 'Edit Product' : 'Add Product'),
      content: SizedBox(
        width: 640,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'English Name *',
                          hintText: 'e.g. Wheat (Super)',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Product name is required'
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _urduNameController,
                        textDirection: TextDirection.rtl,
                        decoration: const InputDecoration(
                          labelText: 'Urdu Name (اردو نام)',
                          hintText: 'مثال: گندم',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _skuController,
                        decoration: const InputDecoration(
                          labelText: 'SKU / Code',
                          hintText: 'e.g. WHT-01',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _ratePerMunController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Rate per Mun (Rs.)',
                          hintText: 'e.g. 3950',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return null;
                          try {
                            final paisa = MandiMath.rupeesToPaisa(v);
                            if (paisa < 0) return 'Must be >= 0';
                            return null;
                          } on FormatException catch (e) {
                            return e.message;
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _kgPerMunController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Kg per Mun',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Required';
                          }
                          try {
                            final g = MandiMath.kgStringToGrams(v);
                            if (g <= 0) return 'Must be > 0';
                            return null;
                          } on FormatException catch (e) {
                            return e.message;
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _commissionPctController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Default Commission (%)',
                          hintText: 'e.g. 2.50',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return null;
                          try {
                            final bps = MandiMath.rupeesToPaisa(v);
                            if (bps < 0) return 'Must be >= 0';
                            return null;
                          } on FormatException catch (e) {
                            return e.message;
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Active'),
                        value: _isActive,
                        onChanged: (val) => setState(() => _isActive = val),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Text(
                  'Multi-Unit Packings',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 16),
                      label: const Text('100kg Bori'),
                      onPressed: () =>
                          _addPackingPreset(PackingDraft.bori100kg()),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 16),
                      label: const Text('50kg Katta'),
                      onPressed: () =>
                          _addPackingPreset(PackingDraft.katta50kg()),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 16),
                      label: const Text('40kg Mun'),
                      onPressed: () =>
                          _addPackingPreset(PackingDraft.mun40kg()),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 16),
                      label: const Text('1kg Retail'),
                      onPressed: () =>
                          _addPackingPreset(PackingDraft.retail1kg()),
                    ),
                    ActionChip(
                      avatar: const Icon(Icons.tune, size: 16),
                      label: const Text('Custom Unit'),
                      onPressed: () => _addPackingPreset(
                        const PackingDraft(
                          unitName: '',
                          weightGrams: 25000,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (_packingRows.isEmpty)
                  Text(
                    'No packings configured. Tap a preset above to add multi-unit packings.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                for (var i = 0; i < _packingRows.length; i++)
                  _PackingEditorTile(
                    index: i,
                    row: _packingRows[i],
                    onSetDefault: () => _setDefaultRow(i),
                    onRemove: () => _removeRow(i),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(_saving ? 'Saving...' : 'Save Product'),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final rateMunText = _ratePerMunController.text.trim();
      final ratePerMunPaisa =
          rateMunText.isEmpty ? 0 : MandiMath.rupeesToPaisa(rateMunText);
      final commText = _commissionPctController.text.trim();
      final commissionBps =
          commText.isEmpty ? 0 : MandiMath.rupeesToPaisa(commText);
      final gramsPerMun =
          MandiMath.kgStringToGrams(_kgPerMunController.text.trim());

      final drafts = <PackingDraft>[];
      for (var i = 0; i < _packingRows.length; i++) {
        final r = _packingRows[i];
        final weightGrams =
            MandiMath.kgStringToGrams(r.weightKgController.text.trim());
        final tareText = r.tareGramsController.text.trim();
        final tareGrams = tareText.isEmpty ? 0 : int.parse(tareText);
        final rateText = r.rateRupeesController.text.trim();
        final ratePaisa =
            rateText.isEmpty ? 0 : MandiMath.rupeesToPaisa(rateText);

        drafts.add(
          PackingDraft(
            id: r.id,
            unitName: r.unitNameController.text.trim(),
            urduUnitName: r.urduUnitNameController.text.trim(),
            unitCode: r.unitCode,
            weightGrams: weightGrams,
            tareGrams: tareGrams,
            ratePaisa: ratePaisa,
            isDefault: r.isDefault,
            sortOrder: i,
          ),
        );
      }

      await ref.read(masterDataControllerProvider).saveProductWithPackings(
            id: widget.existing?.product.id,
            name: _nameController.text,
            urduName: _urduNameController.text,
            sku: _skuController.text,
            defaultGramsPerMun: gramsPerMun,
            defaultCommissionBps: commissionBps,
            defaultRatePerMunPaisa: ratePerMunPaisa,
            isActive: _isActive,
            packings: drafts,
          );
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _PackingEditorTile extends StatelessWidget {
  const _PackingEditorTile({
    required this.index,
    required this.row,
    required this.onSetDefault,
    required this.onRemove,
  });

  final int index;
  final _EditablePackingRow row;
  final VoidCallback onSetDefault;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: row.isDefault ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'Default POS packing',
                onPressed: onSetDefault,
                icon: Icon(
                  row.isDefault ? Icons.star : Icons.star_border,
                  color: row.isDefault ? scheme.primary : scheme.outline,
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: row.unitNameController,
                  decoration: const InputDecoration(
                    labelText: 'Unit Name *',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: row.urduUnitNameController,
                  textDirection: TextDirection.rtl,
                  decoration: const InputDecoration(
                    labelText: 'Urdu Unit',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Remove packing',
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const SizedBox(width: 48),
              Expanded(
                child: TextFormField(
                  controller: row.weightKgController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Weight (Kg) *',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Required';
                    try {
                      final g = MandiMath.kgStringToGrams(v);
                      if (g <= 0) return '> 0';
                      return null;
                    } on FormatException catch (e) {
                      return e.message;
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: row.tareGramsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Tare (g)',
                    hintText: '0',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return null;
                    final parsed = int.tryParse(v.trim());
                    if (parsed == null || parsed < 0) return 'Invalid';
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: row.rateRupeesController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Unit Rate (Rs.)',
                    hintText: 'Auto from Mun',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return null;
                    try {
                      final p = MandiMath.rupeesToPaisa(v);
                      if (p < 0) return '>= 0';
                      return null;
                    } on FormatException catch (e) {
                      return e.message;
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

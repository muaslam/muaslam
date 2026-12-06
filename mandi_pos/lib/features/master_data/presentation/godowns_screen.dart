import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/mandi_math.dart';
import '../providers/master_data_providers.dart';
import 'master_data_widgets.dart';

/// Master Data screen for managing Godowns (warehouses/sheds) with live
/// aggregated stock indicators from [godownStockProvider].
class GodownsScreen extends ConsumerWidget {
  const GodownsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final godownsAsync = ref.watch(godownsStreamProvider);
    final activeOnly = ref.watch(godownActiveOnlyProvider);
    final stockAsync = ref.watch(
      godownStockProvider((
        godownId: null,
        commodityId: null,
        includeZeroStock: false,
      )),
    );

    final stockByGodown = <String, List<GodownStockSummary>>{};
    for (final line in stockAsync.valueOrNull ?? const <GodownStockSummary>[]) {
      stockByGodown.putIfAbsent(line.godownId, () => []).add(line);
    }

    return Column(
      children: [
        MasterDataToolbar(
          searchHint: 'Search godown name, code, or location...',
          onSearchChanged: (value) =>
              ref.read(godownSearchQueryProvider.notifier).state = value,
          activeOnly: activeOnly,
          onActiveOnlyChanged: (value) =>
              ref.read(godownActiveOnlyProvider.notifier).state = value,
          addButtonLabel: 'Add Godown',
          onAddPressed: () => _openGodownDialog(context, ref),
        ),
        Expanded(
          child: godownsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error loading godowns: $err')),
            data: (godowns) {
              if (godowns.isEmpty) {
                return MasterEmptyState(
                  icon: Icons.warehouse_outlined,
                  title: 'No godowns found',
                  subtitle:
                      'Add your warehouses or sheds to track Bori and Mun inventory.',
                  actionLabel: 'Add Godown',
                  onAction: () => _openGodownDialog(context, ref),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: godowns.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final godown = godowns[index];
                  final lines =
                      stockByGodown[godown.id] ?? const <GodownStockSummary>[];
                  return _GodownCard(
                    godown: godown,
                    stockLines: lines,
                    onEdit: () => _openGodownDialog(context, ref, godown: godown),
                    onToggleActive: () => _toggleActive(context, ref, godown),
                    onDelete: () => _deleteGodown(context, ref, godown),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openGodownDialog(
    BuildContext context,
    WidgetRef ref, {
    Godown? godown,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => _GodownFormDialog(godown: godown),
    );
  }

  Future<void> _toggleActive(
    BuildContext context,
    WidgetRef ref,
    Godown godown,
  ) async {
    try {
      await ref.read(masterDataControllerProvider).setGodownActive(
            id: godown.id,
            isActive: !godown.isActive,
          );
    } catch (e) {
      if (context.mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    }
  }

  Future<void> _deleteGodown(
    BuildContext context,
    WidgetRef ref,
    Godown godown,
  ) async {
    try {
      await ref.read(masterDataControllerProvider).deleteGodownIfUnused(godown.id);
      if (context.mounted) {
        showMasterSnackBar(context, 'Deleted "${godown.name}".');
      }
    } catch (e) {
      if (context.mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    }
  }
}

class _GodownCard extends StatelessWidget {
  const _GodownCard({
    required this.godown,
    required this.stockLines,
    required this.onEdit,
    required this.onToggleActive,
    required this.onDelete,
  });

  final Godown godown;
  final List<GodownStockSummary> stockLines;
  final VoidCallback onEdit;
  final VoidCallback onToggleActive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalGrams =
        stockLines.fold<int>(0, (sum, s) => sum + s.totalWeightGrams);
    final totalBori = stockLines.fold<int>(0, (sum, s) => sum + s.totalBori);
    final stockMun = MandiMath.gramsToMunKg(totalGrams);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warehouse_outlined),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            godown.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (godown.code != null)
                            Chip(
                              label: Text(godown.code!),
                              visualDensity: VisualDensity.compact,
                            ),
                          ActiveStatusBadge(isActive: godown.isActive),
                        ],
                      ),
                      if (godown.location != null)
                        Text(
                          godown.location!,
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
                      child: Text(godown.isActive ? 'Deactivate' : 'Activate'),
                    ),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                _InfoPill(
                  icon: Icons.inventory_2_outlined,
                  label: stockLines.isEmpty
                      ? 'Empty (0 Stock)'
                      : '${stockLines.length} item(s) • ${stockMun.format()} • $totalBori Bori',
                ),
                if (godown.capacityGrams != null)
                  _InfoPill(
                    icon: Icons.straighten,
                    label:
                        'Capacity: ${MandiMath.gramsToMunKg(godown.capacityGrams!).format()}',
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: scheme.primary),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _GodownFormDialog extends ConsumerStatefulWidget {
  const _GodownFormDialog({this.godown});

  final Godown? godown;

  @override
  ConsumerState<_GodownFormDialog> createState() => _GodownFormDialogState();
}

class _GodownFormDialogState extends ConsumerState<_GodownFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _locationController;
  late final TextEditingController _capacityKgController;
  late bool _isActive;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final g = widget.godown;
    _nameController = TextEditingController(text: g?.name ?? '');
    _codeController = TextEditingController(text: g?.code ?? '');
    _locationController = TextEditingController(text: g?.location ?? '');
    _capacityKgController = TextEditingController(
      text: g?.capacityGrams != null
          ? MandiMath.formatGramsNumber(g!.capacityGrams!)
          : '',
    );
    _isActive = g?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _locationController.dispose();
    _capacityKgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.godown != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Godown' : 'Add Godown'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Godown Name *',
                    hintText: 'e.g. Main Shed A',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Godown name is required'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: 'Godown Code',
                    hintText: 'e.g. GD-01',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location / Plot',
                    hintText: 'e.g. Grain Market Gate 2',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _capacityKgController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Capacity (Kg)',
                    hintText: 'Optional, e.g. 50000',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return null;
                    try {
                      final g = MandiMath.kgStringToGrams(v);
                      if (g <= 0) return 'Capacity must be > 0';
                      return null;
                    } on FormatException catch (e) {
                      return e.message;
                    }
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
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
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final capText = _capacityKgController.text.trim();
      final capacityGrams =
          capText.isEmpty ? null : MandiMath.kgStringToGrams(capText);

      await ref.read(masterDataControllerProvider).saveGodown(
            id: widget.godown?.id,
            name: _nameController.text,
            code: _codeController.text,
            location: _locationController.text,
            capacityGrams: capacityGrams,
            isActive: _isActive,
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

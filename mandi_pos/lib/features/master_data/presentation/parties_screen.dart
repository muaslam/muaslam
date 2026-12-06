import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';
import '../../../core/utils/mandi_math.dart';
import '../providers/master_data_providers.dart';
import 'master_data_widgets.dart';

/// Master Data screen for Parties: Customers, Farmers (Zamindars),
/// Mills (Factories), and Brokers with live Khata balances.
class PartiesScreen extends ConsumerWidget {
  const PartiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balancesAsync = ref.watch(filteredPartyBalancesProvider);
    final selectedType = ref.watch(partyTypeFilterProvider);
    final activeOnly = ref.watch(partyActiveOnlyProvider);

    return Column(
      children: [
        MasterDataToolbar(
          searchHint: 'Search party English name, Urdu name, phone, or city...',
          onSearchChanged: (value) =>
              ref.read(partySearchQueryProvider.notifier).state = value,
          activeOnly: activeOnly,
          onActiveOnlyChanged: (value) =>
              ref.read(partyActiveOnlyProvider.notifier).state = value,
          addButtonLabel: 'Add Party',
          onAddPressed: () => _openPartyDialog(
            context,
            ref,
            initialType: selectedType,
          ),
          extraFilterWidget: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: selectedType == null,
                  onSelected: (_) =>
                      ref.read(partyTypeFilterProvider.notifier).state = null,
                ),
                const SizedBox(width: 8),
                for (final type in MandiPartyType.values) ...[
                  ChoiceChip(
                    label: Text('${type.englishLabel} (${type.urduLabel})'),
                    selected: selectedType == type.dbValue,
                    onSelected: (_) => ref
                        .read(partyTypeFilterProvider.notifier)
                        .state = type.dbValue,
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
        ),
        Expanded(
          child: balancesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) =>
                Center(child: Text('Error loading parties: $err')),
            data: (parties) {
              if (parties.isEmpty) {
                return MasterEmptyState(
                  icon: Icons.people_outline,
                  title: 'No parties found',
                  subtitle:
                      'Add Customers, Farmers, Mills, and Brokers to manage POS billing and Khata balances.',
                  actionLabel: 'Add Party',
                  onAction: () => _openPartyDialog(
                    context,
                    ref,
                    initialType: selectedType,
                  ),
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: parties.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final summary = parties[index];
                  return _PartyCard(
                    summary: summary,
                    onEdit: () => _editPartyById(context, ref, summary.partyId),
                    onToggleActive: () =>
                        _toggleActive(context, ref, summary),
                    onDelete: () => _deleteParty(context, ref, summary),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _openPartyDialog(
    BuildContext context,
    WidgetRef ref, {
    Party? existing,
    String? initialType,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _PartyFormDialog(
        existing: existing,
        initialType: initialType,
      ),
    );
  }

  Future<void> _editPartyById(
    BuildContext context,
    WidgetRef ref,
    String partyId,
  ) async {
    final db = ref.read(appDatabaseProvider);
    final party = await (db.select(db.parties)
          ..where((p) => p.id.equals(partyId)))
        .getSingleOrNull();
    if (party == null || !context.mounted) return;
    await _openPartyDialog(context, ref, existing: party);
  }

  Future<void> _toggleActive(
    BuildContext context,
    WidgetRef ref,
    PartyBalanceSummary summary,
  ) async {
    try {
      await ref.read(masterDataControllerProvider).setPartyActive(
            id: summary.partyId,
            isActive: !summary.isActive,
          );
    } catch (e) {
      if (context.mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    }
  }

  Future<void> _deleteParty(
    BuildContext context,
    WidgetRef ref,
    PartyBalanceSummary summary,
  ) async {
    try {
      await ref
          .read(masterDataControllerProvider)
          .deletePartyIfUnused(summary.partyId);
      if (context.mounted) {
        showMasterSnackBar(context, 'Deleted "${summary.partyName}".');
      }
    } catch (e) {
      if (context.mounted) {
        showMasterSnackBar(context, e.toString(), isError: true);
      }
    }
  }
}

class _PartyCard extends StatelessWidget {
  const _PartyCard({
    required this.summary,
    required this.onEdit,
    required this.onToggleActive,
    required this.onDelete,
  });

  final PartyBalanceSummary summary;
  final VoidCallback onEdit;
  final VoidCallback onToggleActive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final type = MandiPartyType.fromDb(summary.partyType);

    final balanceLabel = summary.isSettled
        ? 'Settled (${MandiMath.formatPaisa(0)})'
        : summary.isReceivable
            ? 'Receivable: ${summary.formattedAbsBalance}'
            : 'Payable: ${summary.formattedAbsBalance}';

    final balanceColor = summary.isSettled
        ? scheme.onSurfaceVariant
        : summary.isReceivable
            ? const Color(0xFF1B5E20)
            : scheme.error;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              child: Text(
                summary.partyName.isNotEmpty
                    ? summary.partyName[0].toUpperCase()
                    : '?',
              ),
            ),
            const SizedBox(width: 12),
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
                        summary.partyName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (summary.urduName != null)
                        Text(
                          summary.urduName!,
                          textDirection: TextDirection.rtl,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      Chip(
                        label: Text(type.englishLabel),
                        visualDensity: VisualDensity.compact,
                      ),
                      ActiveStatusBadge(isActive: summary.isActive),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      if (summary.phone != null)
                        Text(
                          summary.phone!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      Text(
                        balanceLabel,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: balanceColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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
                  child: Text(summary.isActive ? 'Deactivate' : 'Activate'),
                ),
                const PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PartyFormDialog extends ConsumerStatefulWidget {
  const _PartyFormDialog({this.existing, this.initialType});

  final Party? existing;
  final String? initialType;

  @override
  ConsumerState<_PartyFormDialog> createState() => _PartyFormDialogState();
}

class _PartyFormDialogState extends ConsumerState<_PartyFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _urduNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _cityController;
  late final TextEditingController _addressController;
  late final TextEditingController _openingBalanceController;
  late final TextEditingController _creditLimitController;

  late MandiPartyType _partyType;
  late bool _openingIsReceivable;
  late bool _isActive;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.existing;
    _nameController = TextEditingController(text: p?.name ?? '');
    _urduNameController = TextEditingController(text: p?.urduName ?? '');
    _phoneController = TextEditingController(text: p?.phone ?? '');
    _cityController = TextEditingController(text: p?.city ?? '');
    _addressController = TextEditingController(text: p?.address ?? '');

    final opening = p?.openingBalancePaisa ?? 0;
    _openingIsReceivable = opening >= 0;
    _openingBalanceController = TextEditingController(
      text: opening == 0
          ? ''
          : MandiMath.formatPaisa(
              opening.abs(),
              currencySymbol: '',
              useThousandsSeparator: false,
            ),
    );
    _creditLimitController = TextEditingController(
      text: p?.creditLimitPaisa != null
          ? MandiMath.formatPaisa(
              p!.creditLimitPaisa!,
              currencySymbol: '',
              useThousandsSeparator: false,
            )
          : '',
    );

    _partyType = MandiPartyType.fromDb(
      p?.partyType ?? widget.initialType ?? MandiPartyType.customer.dbValue,
    );
    _isActive = p?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urduNameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _openingBalanceController.dispose();
    _creditLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Party' : 'Add Party'),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<MandiPartyType>(
                  initialValue: _partyType,
                  decoration: const InputDecoration(
                    labelText: 'Party Type *',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final type in MandiPartyType.values)
                      DropdownMenuItem(
                        value: type,
                        child: Text('${type.englishLabel} (${type.urduLabel})'),
                      ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _partyType = val);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'English Name *',
                          hintText: 'e.g. Al-Rehman Rice Mills',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Party name is required'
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
                          hintText: 'مثال: الرحمٰن رائس ملز',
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
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone',
                          hintText: '0300-1234567',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _cityController,
                        decoration: const InputDecoration(
                          labelText: 'City / Chak',
                          hintText: 'e.g. Okara',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Address',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _openingBalanceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Opening Balance (Rs.)',
                          hintText: '0.00',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return null;
                          try {
                            final p = MandiMath.rupeesToPaisa(v);
                            if (p < 0) return 'Choose Payable below instead';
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
                        controller: _creditLimitController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Credit Limit (Rs.)',
                          hintText: 'Optional',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return null;
                          try {
                            final p = MandiMath.rupeesToPaisa(v);
                            if (p < 0) return 'Must be >= 0';
                            return null;
                          } on FormatException catch (e) {
                            return e.message;
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment<bool>(
                      value: true,
                      label: Text('Receivable (نام / لینا)'),
                    ),
                    ButtonSegment<bool>(
                      value: false,
                      label: Text('Payable (جمع / دینا)'),
                    ),
                  ],
                  selected: {_openingIsReceivable},
                  onSelectionChanged: (sel) =>
                      setState(() => _openingIsReceivable = sel.first),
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
          child: Text(_saving ? 'Saving...' : 'Save Party'),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final openText = _openingBalanceController.text.trim();
      final absOpening =
          openText.isEmpty ? 0 : MandiMath.rupeesToPaisa(openText);
      final signedOpening = _openingIsReceivable ? absOpening : -absOpening;

      final limitText = _creditLimitController.text.trim();
      final creditLimit =
          limitText.isEmpty ? null : MandiMath.rupeesToPaisa(limitText);

      await ref.read(masterDataControllerProvider).saveParty(
            id: widget.existing?.id,
            name: _nameController.text,
            urduName: _urduNameController.text,
            phone: _phoneController.text,
            city: _cityController.text,
            address: _addressController.text,
            partyType: _partyType.dbValue,
            openingBalancePaisa: signedOpening,
            creditLimitPaisa: creditLimit,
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

import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/listing.dart';

/// Bottom sheet for species, price, city, age and sort. Returns the new
/// filter, or null when dismissed.
class ListingFilterSheet extends StatefulWidget {
  const ListingFilterSheet({
    super.key,
    required this.initial,
    required this.options,
    required this.kind,
  });

  final ListingFilter initial;
  final ListingFilterOptions options;
  final ListingKind? kind;

  @override
  State<ListingFilterSheet> createState() => _ListingFilterSheetState();
}

class _ListingFilterSheetState extends State<ListingFilterSheet> {
  late ListingFilter _filter = widget.initial;
  late final TextEditingController _minController = TextEditingController(
    text: widget.initial.minPricePkr?.toString() ?? '',
  );
  late final TextEditingController _maxController = TextEditingController(
    text: widget.initial.maxPricePkr?.toString() ?? '',
  );
  String? _priceError;
  String? _dateError;

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    super.dispose();
  }

  void _reset() {
    setState(() {
      _filter = _filter.clearFilters();
      _minController.clear();
      _maxController.clear();
      _priceError = null;
      _dateError = null;
    });
  }

  void _apply() {
    final min = widget.kind == ListingKind.care
        ? null
        : _parse(_minController.text);
    final max = _parse(_maxController.text);
    if (min != null && max != null && min > max) {
      setState(() => _priceError = 'The minimum is higher than the maximum.');
      return;
    }
    if (widget.kind == ListingKind.care &&
        _filter.careStart != null &&
        _filter.careEnd != null &&
        _filter.careEnd!.isBefore(_filter.careStart!)) {
      setState(() => _dateError = 'The end date is before the start date.');
      return;
    }
    final result = _filter.copyWith(
      minPricePkr: min,
      maxPricePkr: max,
    );
    Navigator.of(context).pop(result);
  }

  Future<void> _pickDate({required bool start}) async {
    final now = DateTime.now();
    final initial =
        (start ? _filter.careStart : _filter.careEnd) ??
        (start ? _filter.careEnd : _filter.careStart) ??
        now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
      helpText: start ? 'Care needed from' : 'Care needed until',
    );
    if (picked == null) return;
    setState(() {
      _dateError = null;
      _filter = start
          ? _filter.copyWith(careStart: DateUtils.dateOnly(picked))
          : _filter.copyWith(careEnd: DateUtils.dateOnly(picked));
    });
  }

  int? _parse(String value) {
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    return int.tryParse(digits);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final insets = MediaQuery.viewInsetsOf(context).bottom;
    final priceHint = widget.kind == ListingKind.care
        ? 'Optional. Free care counts as 0.'
        : 'Optional. Leave blank for any price.';

    return Padding(
      padding: EdgeInsets.only(bottom: insets),
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Filters & sort',
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                  TextButton(onPressed: _reset, child: const Text('Reset')),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
            ),
            Divider(color: theme.colorScheme.outlineVariant),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                children: [
                  const AppEyebrow('Species'),
                  const SizedBox(height: AppSpacing.sm),
                  _ChipRow(
                    values: [
                      null,
                      ...widget.options.species,
                    ],
                    labelFor: (value) => value ?? 'Any species',
                    selected: _filter.species,
                    onSelected: (value) => setState(
                      () => _filter = _filter.copyWith(species: value),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const AppEyebrow('City'),
                  const SizedBox(height: AppSpacing.sm),
                  _ChipRow(
                    values: [null, ...widget.options.cities],
                    labelFor: (value) => value ?? 'Any city',
                    selected: _filter.city,
                    onSelected: (value) => setState(
                      () => _filter = _filter.copyWith(city: value),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (widget.kind == ListingKind.care) ...[
                    const AppEyebrow('Payment'),
                    const SizedBox(height: AppSpacing.sm),
                    _ChipRow<CarePaymentFilter>(
                      values: CarePaymentFilter.values,
                      labelFor: (value) => value!.label,
                      selected: _filter.carePayment,
                      onSelected: (value) => setState(
                        () => _filter = _filter.copyWith(
                          carePayment: value ?? CarePaymentFilter.any,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const AppEyebrow('Dates needed'),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            key: const Key('care-date-from'),
                            onPressed: () => _pickDate(start: true),
                            icon: const Icon(
                              LucideIcons.calendarDays,
                              size: 17,
                            ),
                            label: Text(
                              _filter.careStart == null
                                  ? 'From'
                                  : DateFormat(
                                      'd MMM',
                                    ).format(_filter.careStart!),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 48),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: OutlinedButton.icon(
                            key: const Key('care-date-to'),
                            onPressed: () => _pickDate(start: false),
                            icon: const Icon(
                              LucideIcons.calendarCheck,
                              size: 17,
                            ),
                            label: Text(
                              _filter.careEnd == null
                                  ? 'To'
                                  : DateFormat(
                                      'd MMM',
                                    ).format(_filter.careEnd!),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 48),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Shows requests whose dates overlap this range.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (_dateError != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      FormErrorBanner(message: _dateError!),
                    ],
                    const SizedBox(height: AppSpacing.xl),
                  ],
                  AppEyebrow(
                    widget.kind == ListingKind.care
                        ? 'Max budget (PKR)'
                        : 'Price (PKR)',
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    priceHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      if (widget.kind != ListingKind.care) ...[
                        Expanded(
                          child: AppTextField(
                            controller: _minController,
                            label: 'Minimum',
                            hint: '0',
                            keyboardType: TextInputType.number,
                            prefixText: 'PKR ',
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                      ],
                      Expanded(
                        child: AppTextField(
                          controller: _maxController,
                          label: widget.kind == ListingKind.care
                              ? 'Maximum budget'
                              : 'Maximum',
                          hint: 'Any',
                          keyboardType: TextInputType.number,
                          prefixText: 'PKR ',
                        ),
                      ),
                    ],
                  ),
                  if (_priceError != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    FormErrorBanner(message: _priceError!),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  const AppEyebrow('Age'),
                  const SizedBox(height: AppSpacing.sm),
                  _ChipRow<ListingAgeBand>(
                    values: ListingAgeBand.values,
                    labelFor: (value) => value!.label,
                    selected: _filter.age,
                    onSelected: (value) => setState(
                      () => _filter = _filter.copyWith(
                        age: value ?? ListingAgeBand.any,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  const AppEyebrow('Sort by'),
                  const SizedBox(height: AppSpacing.sm),
                  _ChipRow<ListingSort>(
                    values: ListingSort.values,
                    labelFor: (value) => value!.label,
                    selected: _filter.sort,
                    onSelected: (value) => setState(
                      () => _filter = _filter.copyWith(
                        sort: value ?? ListingSort.newest,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.md,
                AppSpacing.xl,
                AppSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                border: Border(
                  top: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
              ),
              child: FilledButton.icon(
                onPressed: _apply,
                icon: const Icon(Icons.tune, size: 18),
                label: const Text('Show listings'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small wrap of choice chips where null means "Any".
class _ChipRow<T> extends StatelessWidget {
  const _ChipRow({
    required this.values,
    required this.labelFor,
    required this.selected,
    required this.onSelected,
  });

  final List<T?> values;
  final String Function(T? value) labelFor;
  final T? selected;
  final ValueChanged<T?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final value in values)
          ChoiceChip(
            label: Text(labelFor(value)),
            selected: value == selected,
            onSelected: (_) => onSelected(value),
          ),
      ],
    );
  }
}

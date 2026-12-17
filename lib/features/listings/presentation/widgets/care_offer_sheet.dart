import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/listing.dart';
import '../../domain/listing_validators.dart';

/// Collects a caretaker's offer. Returns null when dismissed.
Future<CareOfferInput?> showCareOfferSheet(BuildContext context) {
  return showModalBottomSheet<CareOfferInput>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) => const _CareOfferSheet(),
  );
}

class _CareOfferSheet extends StatefulWidget {
  const _CareOfferSheet();

  @override
  State<_CareOfferSheet> createState() => _CareOfferSheetState();
}

class _CareOfferSheetState extends State<_CareOfferSheet> {
  final _formKey = GlobalKey<FormState>();
  final _message = TextEditingController();
  final _availability = TextEditingController();
  final _price = TextEditingController();
  CareExperience _experience = CareExperience.some;

  @override
  void dispose() {
    _message.dispose();
    _availability.dispose();
    _price.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final digits = _price.text.replaceAll(RegExp(r'[^0-9]'), '');
    Navigator.of(context).pop(
      CareOfferInput(
        message: _message.text.trim(),
        experience: _experience,
        availability: _availability.text.trim(),
        proposedPricePkr: digits.isEmpty ? null : int.tryParse(digits),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final insets = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: insets),
      child: FractionallySizedBox(
        heightFactor: 0.92,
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
                      'Offer to help',
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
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
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.lg,
                    AppSpacing.xl,
                    AppSpacing.xl,
                  ),
                  children: [
                    const AppNote(
                      icon: LucideIcons.lock,
                      title: 'Only the owner sees this',
                      message:
                          'Your phone number is shared only if they accept '
                          'your offer. Everything stays on this device.',
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AppTextField(
                      fieldKey: const Key('offer-message'),
                      controller: _message,
                      label: 'Short message',
                      hint: 'Tell them how you can help and when you are free.',
                      validator: ListingValidators.offerMessage,
                      textCapitalization: TextCapitalization.sentences,
                      maxLines: 4,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const AppEyebrow('Experience'),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        for (final level in CareExperience.values)
                          ChoiceChip(
                            label: Text(level.label),
                            selected: _experience == level,
                            onSelected: (_) =>
                                setState(() => _experience = level),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      fieldKey: const Key('offer-availability'),
                      controller: _availability,
                      label: 'Availability',
                      hint: 'Weekday mornings, weekends, live-in…',
                      validator: ListingValidators.offerAvailability,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      fieldKey: const Key('offer-price'),
                      controller: _price,
                      label: 'Proposed price (optional)',
                      hint: 'Leave blank to accept the owner’s offer',
                      prefixText: 'PKR ',
                      keyboardType: TextInputType.number,
                      validator: ListingValidators.priceOptional,
                    ),
                  ],
                ),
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
                key: const Key('offer-submit'),
                onPressed: _submit,
                icon: const Icon(LucideIcons.send, size: 18),
                label: const Text('Send offer'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

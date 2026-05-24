import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/season_type.dart';
import '../providers/season_providers.dart';

/// Screen for creating a new farming season.
class CreateSeasonScreen extends ConsumerStatefulWidget {
  const CreateSeasonScreen({super.key});

  @override
  ConsumerState<CreateSeasonScreen> createState() => _CreateSeasonScreenState();
}

class _CreateSeasonScreenState extends ConsumerState<CreateSeasonScreen> {
  late final TextEditingController _nameController;
  var _initialized = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickStartDate(DateTime? current) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      ref.read(createSeasonProvider.notifier).setStartDate(picked);
    }
  }

  String _formatDisplayDate(DateTime? date) {
    if (date == null) return 'Select start date';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(createSeasonProvider);

    if (!_initialized) {
      _nameController.text = formState.name;
      _initialized = true;
    }

    ref.listen(createSeasonProvider.select((state) => state.name), (prev, next) {
      if (_nameController.text != next) {
        _nameController.text = next;
      }
    });

    final notifier = ref.read(createSeasonProvider.notifier);
    final year = formState.year == 0 ? DateTime.now().year : formState.year;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Season'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: AppSpacing.lg,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.contentMaxWidth(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'New Season',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Set up a season to track crops, expenses, and income.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.6),
                      ),
                ),
                const SizedBox(height: AppSpacing.xl),
                if (formState.errorMessage != null) ...[
                  ErrorView(message: formState.errorMessage!),
                  const SizedBox(height: AppSpacing.md),
                ],
                DropdownButtonFormField<SeasonType>(
                  initialValue: formState.seasonType,
                  decoration: const InputDecoration(
                    labelText: 'Season Type',
                    border: OutlineInputBorder(),
                  ),
                  items: SeasonType.values
                      .map(
                        (type) => DropdownMenuItem(
                          value: type,
                          child: Text(type.displayName),
                        ),
                      )
                      .toList(),
                  onChanged:
                      formState.isSubmitting ? null : notifier.setSeasonType,
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<int>(
                  initialValue: year,
                  decoration: const InputDecoration(
                    labelText: 'Year',
                    border: OutlineInputBorder(),
                  ),
                  items: List.generate(5, (index) {
                    final value = DateTime.now().year - 1 + index;
                    return DropdownMenuItem(
                      value: value,
                      child: Text(value.toString()),
                    );
                  }),
                  onChanged: formState.isSubmitting
                      ? null
                      : (value) {
                          if (value != null) notifier.setYear(value);
                        },
                ),
                const SizedBox(height: AppSpacing.md),
                CustomTextField(
                  label: 'Season Name',
                  hint: 'Monsoon 2026',
                  controller: _nameController,
                  enabled: !formState.isSubmitting,
                  onChanged: notifier.setName,
                ),
                const SizedBox(height: AppSpacing.md),
                InkWell(
                  onTap: formState.isSubmitting
                      ? null
                      : () => _pickStartDate(formState.startDate),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Start Date',
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today_outlined),
                    ),
                    child: Text(_formatDisplayDate(formState.startDate)),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                PrimaryButton(
                  label: 'Create Season',
                  isLoading: formState.isSubmitting,
                  onPressed: formState.isSubmitting
                      ? null
                      : () async {
                          try {
                            final success = await notifier.submit();
                            if (success && context.mounted) {
                              SnackbarUtils.showSuccess(
                                context,
                                'Season created successfully.',
                              );
                              context.pop();
                            }
                          } catch (error) {
                            if (context.mounted) {
                              SnackbarUtils.showApiError(context, error);
                            }
                          }
                        },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

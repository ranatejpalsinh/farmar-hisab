import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/season.dart';

/// List tile for a season with status badge and optional close action.
class SeasonTile extends StatelessWidget {
  const SeasonTile({
    super.key,
    required this.season,
    this.onClose,
    this.isClosing = false,
  });

  final Season season;
  final VoidCallback? onClose;
  final bool isClosing;

  @override
  Widget build(BuildContext context) {
    final isActive = season.isActive;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          season.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      _StatusChip(isActive: isActive),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    season.dateRangeLabel,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
            if (isActive && onClose != null) ...[
              const SizedBox(width: AppSpacing.sm),
              isClosing
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : IconButton(
                      onPressed: onClose,
                      icon: const Icon(Icons.lock_outline),
                      tooltip: 'Close season',
                      color: AppColors.textSecondary,
                    ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary.withValues(alpha: 0.12)
            : AppColors.border.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Text(
        isActive ? 'Active' : 'Closed',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: isActive ? AppColors.primary : AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

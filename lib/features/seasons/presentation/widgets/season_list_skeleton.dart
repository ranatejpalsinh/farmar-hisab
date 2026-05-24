import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/list_skeleton.dart';

/// Loading skeleton for the seasons list screen.
class SeasonListSkeleton extends StatelessWidget {
  const SeasonListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.md),
      child: ListSkeleton(itemCount: 4, itemHeight: 96),
    );
  }
}

/// Compact skeleton for dashboard active season section.
class ActiveSeasonSkeleton extends StatelessWidget {
  const ActiveSeasonSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.md),
      child: ListSkeleton(itemCount: 1, itemHeight: 120),
    );
  }
}

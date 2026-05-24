import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../auth/presentation/providers/auth_state.dart';
import '../../../seasons/presentation/providers/season_providers.dart';
import '../../../seasons/presentation/providers/season_state.dart';
import '../../../seasons/presentation/widgets/active_season_card.dart';
import '../../../seasons/presentation/widgets/no_active_season_cta.dart';
import '../../../seasons/presentation/widgets/season_list_skeleton.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/routes/route_paths.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/empty_state_widget.dart';

/// Dashboard home screen with active season summary and logout support.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final seasonState = ref.read(seasonsProvider);
      if (seasonState is SeasonInitial) {
        ref.read(seasonsProvider.notifier).loadSeasons();
      }
    });
  }

  Future<void> _logout() async {
    try {
      await ref.read(authNotifierProvider.notifier).logout();
      if (mounted) {
        context.go(RoutePaths.login);
      }
    } catch (error) {
      if (mounted) {
        SnackbarUtils.showApiError(context, error);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final isAuthLoading = ref.watch(authNotifierProvider).isLoading;
    final seasonState = ref.watch(seasonsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            onPressed: isAuthLoading ? null : _logout,
            icon: isAuthLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user != null
                            ? 'Welcome, ${user.name}'
                            : 'Welcome to ${AppConstants.appName}',
                        style: context.textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Manage your farm seasons, expenses, and income.',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurface.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              seasonState.map(
                initial: (_) => const ActiveSeasonSkeleton(),
                loading: (_) => const ActiveSeasonSkeleton(),
                loaded: (loaded) {
                  if (loaded.activeSeason != null) {
                    return ActiveSeasonCard(
                      season: loaded.activeSeason!,
                      compact: true,
                    );
                  }
                  return const NoActiveSeasonCta(compact: true);
                },
                error: (error) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Text(
                      error.message,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.error,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Expanded(
                child: EmptyStateWidget(
                  icon: Icons.dashboard_outlined,
                  title: 'Dashboard coming soon',
                  subtitle:
                      'Farms, labour, transactions, and reports will appear here.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

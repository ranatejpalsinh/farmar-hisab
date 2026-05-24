import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_paths.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/season.dart';
import '../providers/season_providers.dart';
import '../providers/season_state.dart';
import '../widgets/active_season_card.dart';
import '../widgets/close_season_dialog.dart';
import '../widgets/no_active_season_cta.dart';
import '../widgets/season_list_skeleton.dart';
import '../widgets/season_tile.dart';

/// Screen listing all seasons with active season highlight.
class SeasonsListScreen extends ConsumerStatefulWidget {
  const SeasonsListScreen({super.key});

  @override
  ConsumerState<SeasonsListScreen> createState() => _SeasonsListScreenState();
}

class _SeasonsListScreenState extends ConsumerState<SeasonsListScreen> {
  int? _closingSeasonId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadIfNeeded();
    });
  }

  void _loadIfNeeded() {
    final state = ref.read(seasonsProvider);
    if (state is SeasonInitial || state is SeasonError) {
      ref.read(seasonsProvider.notifier).loadSeasons();
    }
  }

  Future<void> _refresh() async {
    try {
      await ref.read(seasonsProvider.notifier).refresh();
    } catch (error) {
      if (mounted) {
        SnackbarUtils.showApiError(context, error);
      }
    }
  }

  Future<void> _onCloseSeason(Season season) async {
    final confirmed = await showCloseSeasonDialog(context, season);
    if (confirmed != true || !mounted) return;

    setState(() => _closingSeasonId = season.id);

    try {
      await ref.read(seasonsProvider.notifier).closeSeason(season.id);
      if (mounted) {
        SnackbarUtils.showSuccess(context, 'Season closed successfully.');
      }
    } catch (error) {
      if (mounted) {
        SnackbarUtils.showApiError(context, error);
      }
    } finally {
      if (mounted) {
        setState(() => _closingSeasonId = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final seasonState = ref.watch(seasonsProvider);
    final hasActiveSeason = seasonState.activeSeason != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Seasons'),
      ),
      floatingActionButton: hasActiveSeason
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push(RoutePaths.seasonsCreate),
              icon: const Icon(Icons.add),
              label: const Text('Create Season'),
            ),
      body: SafeArea(
        child: seasonState.map(
          initial: (_) => const SeasonListSkeleton(),
          loading: (_) => const SeasonListSkeleton(),
          loaded: (loaded) => _LoadedSeasonsBody(
            seasons: loaded.seasons,
            activeSeason: loaded.activeSeason,
            closingSeasonId: _closingSeasonId,
            onRefresh: _refresh,
            onCloseSeason: _onCloseSeason,
          ),
          error: (error) => _ErrorSeasonsBody(
            message: error.message,
            onRetry: () => ref.read(seasonsProvider.notifier).loadSeasons(),
          ),
        ),
      ),
    );
  }
}

class _LoadedSeasonsBody extends StatelessWidget {
  const _LoadedSeasonsBody({
    required this.seasons,
    required this.activeSeason,
    required this.closingSeasonId,
    required this.onRefresh,
    required this.onCloseSeason,
  });

  final List<Season> seasons;
  final Season? activeSeason;
  final int? closingSeasonId;
  final Future<void> Function() onRefresh;
  final Future<void> Function(Season season) onCloseSeason;

  @override
  Widget build(BuildContext context) {
    final hasActiveSeason = activeSeason != null;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context),
          vertical: AppSpacing.lg,
        ),
        children: [
          if (activeSeason != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: ActiveSeasonCard(season: activeSeason!),
            )
          else
            const Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.lg),
              child: NoActiveSeasonCta(),
            ),
          Text(
            'All Seasons',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (seasons.isEmpty)
            EmptyStateWidget(
              icon: Icons.calendar_month_outlined,
              title: 'No seasons yet',
              subtitle: 'Create your first season to start farm accounting.',
              action: hasActiveSeason
                  ? null
                  : PrimaryButton(
                      label: 'Create Season',
                      isExpanded: false,
                      onPressed: () => context.push(RoutePaths.seasonsCreate),
                    ),
            )
          else
            ...seasons.map(
              (season) => SeasonTile(
                season: season,
                isClosing: closingSeasonId == season.id,
                onClose:
                    season.isActive ? () => onCloseSeason(season) : null,
              ),
            ),
        ],
      ),
    );
  }
}

class _ErrorSeasonsBody extends StatelessWidget {
  const _ErrorSeasonsBody({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            EmptyStateWidget(
              icon: Icons.error_outline,
              title: 'Unable to load seasons',
              subtitle: message,
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Retry',
              isExpanded: false,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/season_remote_datasource.dart';
import '../../data/repositories/season_repository_impl.dart';
import '../../domain/entities/season.dart';
import '../../domain/repositories/season_repository.dart';
import 'create_season_notifier.dart';
import 'create_season_state.dart';
import 'season_state.dart';
import 'seasons_notifier.dart';

/// Season remote datasource provider.
final seasonRemoteDataSourceProvider = Provider<SeasonRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return SeasonRemoteDataSourceImpl(dio);
});

/// Season repository provider.
final seasonRepositoryProvider = Provider<SeasonRepository>((ref) {
  return SeasonRepositoryImpl(ref.watch(seasonRemoteDataSourceProvider));
});

/// Seasons list and active season state provider.
final seasonsProvider =
    StateNotifierProvider<SeasonsNotifier, SeasonState>((ref) {
  return SeasonsNotifier(ref.watch(seasonRepositoryProvider));
});

/// Derived provider for the currently active season.
final activeSeasonProvider = Provider<AsyncValue<Season?>>((ref) {
  final state = ref.watch(seasonsProvider);

  return state.when(
    initial: () => const AsyncData(null),
    loading: () => const AsyncLoading(),
    loaded: (_, activeSeason) => AsyncData(activeSeason),
    error: (message) => AsyncError(message, StackTrace.current),
  );
});

/// Create season form provider.
final createSeasonProvider =
    StateNotifierProvider.autoDispose<CreateSeasonNotifier, CreateSeasonState>(
  (ref) {
    return CreateSeasonNotifier(
      ref.watch(seasonRepositoryProvider),
      ref.read(seasonsProvider.notifier),
    );
  },
);

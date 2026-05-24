import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/entities/season.dart';
import '../../domain/repositories/season_repository.dart';
import 'season_state.dart';

/// Manages seasons list and active season state.
class SeasonsNotifier extends StateNotifier<SeasonState> {
  SeasonsNotifier(this._repository) : super(const SeasonState.initial());

  final SeasonRepository _repository;

  Future<void> loadSeasons() async {
    if (state is! SeasonLoaded) {
      state = const SeasonState.loading();
    }

    try {
      final results = await Future.wait([
        _repository.getSeasons(),
        _repository.getActiveSeason(),
      ]);

      final seasons = results[0] as List<Season>;
      final activeSeason = results[1] as Season?;

      state = SeasonState.loaded(
        seasons: seasons,
        activeSeason: activeSeason,
      );
    } catch (error) {
      state = SeasonState.error(_messageFrom(error));
      rethrow;
    }
  }

  Future<void> refresh() => loadSeasons();

  Future<void> closeSeason(int id) async {
    final previous = state;
    state = const SeasonState.loading();

    try {
      await _repository.closeSeason(id);
      await loadSeasons();
    } catch (error) {
      state = previous;
      rethrow;
    }
  }

  void invalidate() {
    state = const SeasonState.initial();
  }

  String _messageFrom(Object error) {
    if (error is ApiException) return error.message;
    return 'Something went wrong. Please try again.';
  }
}

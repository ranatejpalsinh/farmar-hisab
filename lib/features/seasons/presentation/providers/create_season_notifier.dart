import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/entities/season_type.dart';
import '../../domain/repositories/season_repository.dart';
import 'create_season_state.dart';
import 'seasons_notifier.dart';

/// Manages create season form state and submission.
class CreateSeasonNotifier extends StateNotifier<CreateSeasonState> {
  CreateSeasonNotifier(
    this._repository,
    this._seasonsNotifier,
  )   : super(
          CreateSeasonState(
            year: DateTime.now().year,
            seasonType: SeasonType.kharif,
            name: SeasonType.kharif.suggestedName(DateTime.now().year),
            startDate: DateTime.now(),
          ),
        ) {
    _checkActiveSeasonGuard();
  }

  final SeasonRepository _repository;
  final SeasonsNotifier _seasonsNotifier;

  Future<void> _checkActiveSeasonGuard() async {
    try {
      final active = await _repository.getActiveSeason();
      if (active != null) {
        state = state.copyWith(
          errorMessage:
              'You already have an active season. Close it before opening a new one.',
        );
      }
    } catch (_) {
      // Ignore — server will validate on submit.
    }
  }

  void setSeasonType(SeasonType? type) {
    if (type == null) return;
    final year = state.year == 0 ? DateTime.now().year : state.year;
    state = state.copyWith(
      seasonType: type,
      year: year,
      name: type.suggestedName(year),
      errorMessage: null,
    );
  }

  void setYear(int year) {
    final type = state.seasonType ?? SeasonType.kharif;
    state = state.copyWith(
      year: year,
      name: type.suggestedName(year),
      errorMessage: null,
    );
  }

  void setName(String name) {
    state = state.copyWith(name: name, errorMessage: null);
  }

  void setStartDate(DateTime date) {
    state = state.copyWith(startDate: date, errorMessage: null);
  }

  Future<bool> submit() async {
    final name = state.name.trim();
    final startDate = state.startDate;

    if (name.isEmpty) {
      state = state.copyWith(errorMessage: 'Season name is required.');
      return false;
    }

    if (startDate == null) {
      state = state.copyWith(errorMessage: 'Start date is required.');
      return false;
    }

    state = state.copyWith(isSubmitting: true, errorMessage: null);

    try {
      final active = await _repository.getActiveSeason();
      if (active != null) {
        state = state.copyWith(
          isSubmitting: false,
          errorMessage:
              'You already have an active season. Close it before opening a new one.',
        );
        return false;
      }

      await _repository.createSeason(
        name: name,
        startDate: _formatDate(startDate),
      );

      await _seasonsNotifier.loadSeasons();
      state = state.copyWith(isSubmitting: false);
      return true;
    } on ConflictException catch (error) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: error.message,
      );
      rethrow;
    } catch (error) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: error is ApiException
            ? error.message
            : 'Something went wrong. Please try again.',
      );
      rethrow;
    }
  }

  String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }
}

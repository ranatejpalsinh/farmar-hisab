import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/season.dart';

part 'season_state.freezed.dart';

/// State for the seasons list and active season.
@freezed
class SeasonState with _$SeasonState {
  const factory SeasonState.initial() = SeasonInitial;

  const factory SeasonState.loading() = SeasonLoading;

  const factory SeasonState.loaded({
    required List<Season> seasons,
    Season? activeSeason,
  }) = SeasonLoaded;

  const factory SeasonState.error(String message) = SeasonError;
}

/// Convenience getters for season state.
extension SeasonStateX on SeasonState {
  bool get isLoading => this is SeasonLoading;

  List<Season> get seasons => maybeWhen(
        loaded: (seasons, _) => seasons,
        orElse: () => const [],
      );

  Season? get activeSeason => maybeWhen(
        loaded: (_, activeSeason) => activeSeason,
        orElse: () => null,
      );
}

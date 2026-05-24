import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/season_type.dart';

part 'create_season_state.freezed.dart';

/// Form state for creating a new season.
@freezed
abstract class CreateSeasonState with _$CreateSeasonState {
  const factory CreateSeasonState({
    SeasonType? seasonType,
    @Default(0) int year,
    @Default('') String name,
    DateTime? startDate,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _CreateSeasonState;
}

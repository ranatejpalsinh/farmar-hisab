import '../../domain/entities/season.dart';
import '../models/season_model.dart';

/// Maps season data models to domain entities.
extension SeasonModelMapper on SeasonModel {
  Season toEntity() {
    return Season(
      id: id,
      name: name,
      startDate: DateTime.parse(startDate),
      endDate: endDate != null ? DateTime.parse(endDate!) : null,
      status: SeasonStatus.fromString(status),
      createdAt: DateTime.parse(createdAt),
      updatedAt: DateTime.parse(updatedAt),
    );
  }
}

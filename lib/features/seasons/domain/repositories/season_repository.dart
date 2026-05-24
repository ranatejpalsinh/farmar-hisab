import '../entities/season.dart';

/// Contract for season operations.
abstract class SeasonRepository {
  Future<List<Season>> getSeasons();

  Future<Season?> getActiveSeason();

  Future<Season> createSeason({
    required String name,
    required String startDate,
  });

  Future<Season> closeSeason(int id);
}

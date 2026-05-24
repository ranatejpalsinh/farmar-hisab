import '../../domain/entities/season.dart';
import '../../domain/repositories/season_repository.dart';
import '../datasources/season_remote_datasource.dart';
import '../mappers/season_mapper.dart';

/// Repository implementation for season operations.
class SeasonRepositoryImpl implements SeasonRepository {
  SeasonRepositoryImpl(this._remoteDataSource);

  final SeasonRemoteDataSource _remoteDataSource;

  @override
  Future<List<Season>> getSeasons() async {
    final models = await _remoteDataSource.getSeasons();
    return models.map((model) => model.toEntity()).toList(growable: false);
  }

  @override
  Future<Season?> getActiveSeason() async {
    final model = await _remoteDataSource.getActiveSeason();
    return model?.toEntity();
  }

  @override
  Future<Season> createSeason({
    required String name,
    required String startDate,
  }) async {
    final model = await _remoteDataSource.createSeason(
      name: name,
      startDate: startDate,
    );
    return model.toEntity();
  }

  @override
  Future<Season> closeSeason(int id) async {
    final model = await _remoteDataSource.closeSeason(id);
    return model.toEntity();
  }
}

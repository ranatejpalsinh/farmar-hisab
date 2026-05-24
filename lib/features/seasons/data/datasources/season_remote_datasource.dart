import 'package:dio/dio.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client_helper.dart';
import '../models/season_model.dart';

/// Remote season API contract.
abstract class SeasonRemoteDataSource {
  Future<List<SeasonModel>> getSeasons();

  Future<SeasonModel?> getActiveSeason();

  Future<SeasonModel> createSeason({
    required String name,
    required String startDate,
  });

  Future<SeasonModel> closeSeason(int id);
}

/// Dio implementation of [SeasonRemoteDataSource].
class SeasonRemoteDataSourceImpl implements SeasonRemoteDataSource {
  SeasonRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<SeasonModel>> getSeasons() {
    return executeRequest(
      () => _dio.get<Map<String, dynamic>>(ApiConstants.seasons),
      (response) => parseEnvelopeList(response, SeasonModel.fromJson),
    );
  }

  @override
  Future<SeasonModel?> getActiveSeason() {
    return executeRequest(
      () => _dio.get<Map<String, dynamic>>(ApiConstants.seasonsActive),
      (response) => parseEnvelopeNullable(response, SeasonModel.fromJson),
    );
  }

  @override
  Future<SeasonModel> createSeason({
    required String name,
    required String startDate,
  }) {
    return executeRequest(
      () => _dio.post<Map<String, dynamic>>(
        ApiConstants.seasons,
        data: {
          'name': name,
          'start_date': startDate,
        },
      ),
      (response) => parseEnvelope(response, SeasonModel.fromJson),
    );
  }

  @override
  Future<SeasonModel> closeSeason(int id) {
    return executeRequest(
      () => _dio.post<Map<String, dynamic>>(ApiConstants.seasonClose(id)),
      (response) => parseEnvelope(response, SeasonModel.fromJson),
    );
  }
}

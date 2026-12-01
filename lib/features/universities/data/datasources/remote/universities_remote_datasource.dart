import 'package:injectable/injectable.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/core/error/data_failure.dart';
import 'package:universities_app/core/network/api_client.dart';
import 'package:universities_app/core/network/api_config.dart';
import 'package:universities_app/features/universities/data/datasources/remote/universities_json_parser.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';

abstract interface class UniversitiesRemoteDataSource {
  Future<Result<List<University>, DataFailure>> getUniversities();
}

@Injectable(as: UniversitiesRemoteDataSource)
class UniversitiesRemoteDataSourceImpl implements UniversitiesRemoteDataSource {
  UniversitiesRemoteDataSourceImpl(this._apiClient, this._parser);

  final ApiClient _apiClient;
  final UniversitiesJsonParser _parser;

  @override
  Future<Result<List<University>, DataFailure>> getUniversities() async {
    final body = await _apiClient.get(ApiConfig.universitiesPath);
    return switch (body) {
      Ok(:final value) => await _parser.parse(value),
      Err(:final error) => Err(error),
    };
  }
}

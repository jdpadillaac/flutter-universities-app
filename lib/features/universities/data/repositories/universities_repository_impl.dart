import 'package:injectable/injectable.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/core/error/data_failure.dart';
import 'package:universities_app/features/universities/data/datasources/remote/universities_remote_datasource.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';
import 'package:universities_app/features/universities/domain/repositories/universities_repository.dart';

@LazySingleton(as: UniversitiesRepository)
class UniversitiesRepositoryImpl implements UniversitiesRepository {
  UniversitiesRepositoryImpl(this._remoteDataSource);

  final UniversitiesRemoteDataSource _remoteDataSource;
  List<University>? _cache;

  @override
  Future<Result<List<University>, DomainFailure>> getUniversities() async {
    final cached = _cache;
    if (cached != null) {
      return Ok(cached);
    }

    final result = await _remoteDataSource.getUniversities();
    switch (result) {
      case Ok(:final value):
        _cache = value;
        return Ok(value);
      case Err(:final error):
        return Err(_mapDataFailure(error));
    }
  }

  DomainFailure _mapDataFailure(DataFailure failure) {
    return switch (failure) {
      NetworkRequestFailure() => UniversitiesUnavailableFailure(cause: failure),
      EmptyResponseFailure() => UniversitiesDataCorruptedFailure(
        cause: failure,
      ),
      InvalidJsonFailure() => UniversitiesDataCorruptedFailure(cause: failure),
      UnexpectedJsonShapeFailure() => UniversitiesDataCorruptedFailure(
        cause: failure,
      ),
    };
  }
}

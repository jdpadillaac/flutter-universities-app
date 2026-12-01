import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/features/universities/domain/config/universities_list_config.dart';
import 'package:universities_app/features/universities/domain/entities/universities_slice_entity.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';
import 'package:universities_app/features/universities/domain/repositories/universities_repository.dart';

@injectable
class GetUniversitiesPage {
  const GetUniversitiesPage(this._repository);

  final UniversitiesRepository _repository;

  Future<Result<UniversitiesSliceEntity, DomainFailure>> call({
    required int page,
    int pageSize = UniversitiesListConfig.pageSize,
  }) async {
    if (page < 0) {
      return const Err(InvalidPageFailure());
    }
    if (pageSize <= 0) {
      return const Err(InvalidPageSizeFailure());
    }

    final result = await _repository.getUniversities();
    return switch (result) {
      Ok(:final value) => Ok(_slice(value, page, pageSize)),
      Err(:final error) => Err(error),
    };
  }

  UniversitiesSliceEntity _slice(
    List<University> universities,
    int page,
    int pageSize,
  ) {
    final total = universities.length;
    final start = page * pageSize;
    if (start >= total) {
      return const UniversitiesSliceEntity(items: [], hasReachedMax: true);
    }

    final end = min(start + pageSize, total);
    return UniversitiesSliceEntity(
      items: universities.sublist(start, end),
      hasReachedMax: end >= total,
    );
  }
}

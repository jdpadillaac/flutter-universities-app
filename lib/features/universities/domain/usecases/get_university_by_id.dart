import 'package:injectable/injectable.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';
import 'package:universities_app/features/universities/domain/repositories/universities_repository.dart';

@injectable
class GetUniversityById {
  const GetUniversityById(this._repository);

  final UniversitiesRepository _repository;

  Future<Result<University, DomainFailure>> call(String id) async {
    final result = await _repository.getUniversities();
    return switch (result) {
      Ok(:final value) => _findById(value, id),
      Err(:final error) => Err(error),
    };
  }

  Result<University, DomainFailure> _findById(
    List<University> universities,
    String id,
  ) {
    for (final university in universities) {
      if (university.id == id) {
        return Ok(university);
      }
    }
    return const Err(UniversityNotFoundFailure());
  }
}

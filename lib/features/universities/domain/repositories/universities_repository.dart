import 'package:oxidized/oxidized.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';

abstract interface class UniversitiesRepository {
  Future<Result<List<University>, DomainFailure>> getUniversities();
}

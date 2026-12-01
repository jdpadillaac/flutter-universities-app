import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/features/universities/domain/entities/universities_slice_entity.dart';
import 'package:universities_app/features/universities/domain/entities/university.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';
import 'package:universities_app/features/universities/domain/repositories/universities_repository.dart';
import 'package:universities_app/features/universities/domain/services/university_id_generator.dart';
import 'package:universities_app/features/universities/domain/usecases/get_universities_page.dart';

class MockUniversitiesRepository extends Mock
    implements UniversitiesRepository {}

class UniversityCatalog {
  const UniversityCatalog(this._ids);

  final UniversityIdGenerator _ids;

  List<University> take(int count) {
    return List.generate(count, (index) {
      final domain = 'u$index.edu';
      final name = 'University $index';
      return University(
        id: _ids.buildId(name, domain),
        name: name,
        country: 'Country',
        countryCode: 'CO',
        domains: [domain],
        webPages: ['https://$domain'],
      );
    });
  }
}

void main() {
  late MockUniversitiesRepository repository;
  late GetUniversitiesPage useCase;
  const catalog = UniversityCatalog(UniversityIdGenerator());

  setUp(() {
    repository = MockUniversitiesRepository();
    useCase = GetUniversitiesPage(repository);
  });

  test('returns the first page and keeps the default page size', () async {
    final universities = catalog.take(3);
    when(repository.getUniversities).thenAnswer(
      (_) async => Ok<List<University>, DomainFailure>(universities),
    );

    final result = await useCase(page: 0);

    expect(
      result.unwrap(),
      UniversitiesSliceEntity(items: universities, hasReachedMax: true),
    );
  });

  test('returns a partial last page', () async {
    final universities = catalog.take(5);
    when(repository.getUniversities).thenAnswer(
      (_) async => Ok<List<University>, DomainFailure>(universities),
    );

    final result = await useCase(page: 2, pageSize: 2);

    expect(
      result.unwrap(),
      UniversitiesSliceEntity(
        items: universities.sublist(4),
        hasReachedMax: true,
      ),
    );
  });

  test('returns the first slice when more pages remain', () async {
    final universities = catalog.take(5);
    when(repository.getUniversities).thenAnswer(
      (_) async => Ok<List<University>, DomainFailure>(universities),
    );

    final result = await useCase(page: 0, pageSize: 2);

    expect(
      result.unwrap(),
      UniversitiesSliceEntity(
        items: universities.sublist(0, 2),
        hasReachedMax: false,
      ),
    );
  });

  test('returns an empty page past the end', () async {
    final universities = catalog.take(5);
    when(repository.getUniversities).thenAnswer(
      (_) async => Ok<List<University>, DomainFailure>(universities),
    );

    final result = await useCase(page: 3, pageSize: 2);

    expect(
      result.unwrap(),
      const UniversitiesSliceEntity(items: [], hasReachedMax: true),
    );
  });

  test('propagates Err from the repository', () async {
    const failure = UniversitiesUnavailableFailure();
    when(repository.getUniversities).thenAnswer(
      (_) async => const Err<List<University>, DomainFailure>(failure),
    );

    final result = await useCase(page: 0);

    expect(result.unwrapErr(), failure);
  });

  test('returns InvalidPageFailure when page is below 0', () async {
    final result = await useCase(page: -1);

    expect(result.unwrapErr(), const InvalidPageFailure());
    verifyNever(repository.getUniversities);
  });

  test('returns InvalidPageSizeFailure when pageSize is below 1', () async {
    final result = await useCase(page: 1, pageSize: 0);

    expect(result.unwrapErr(), const InvalidPageSizeFailure());
    verifyNever(repository.getUniversities);
  });
}

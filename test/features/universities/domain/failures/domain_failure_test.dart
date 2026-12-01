import 'package:flutter_test/flutter_test.dart';
import 'package:universities_app/core/error/data_failure.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';

void main() {
  const cause = NetworkRequestFailure(message: 'down', statusCode: 503);

  test('UniversitiesUnavailableFailure stores cause', () {
    const failure = UniversitiesUnavailableFailure(cause: cause);

    expect(failure.message, 'Universities are unavailable.');
    expect(failure.cause, cause);
  });

  test(
    'UniversitiesDataCorruptedFailure uses default message without cause',
    () {
      const failure = UniversitiesDataCorruptedFailure();

      expect(failure.message, 'Universities data is corrupted.');
      expect(failure.cause, isNull);
    },
  );

  test('equality includes cause', () {
    const a = UniversitiesUnavailableFailure(cause: cause);
    const b = UniversitiesUnavailableFailure(cause: cause);
    const c = UniversitiesUnavailableFailure();

    expect(a, equals(b));
    expect(a, isNot(equals(c)));
  });

  test('UniversityNotFoundFailure uses default message', () {
    const failure = UniversityNotFoundFailure();

    expect(failure.message, 'University was not found.');
  });

  test(
    'InvalidPageFailure and InvalidPageSizeFailure use default messages',
    () {
      expect(const InvalidPageFailure().message, 'page must be >= 0');
      expect(const InvalidPageSizeFailure().message, 'pageSize must be > 0');
    },
  );
}

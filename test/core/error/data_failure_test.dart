import 'package:flutter_test/flutter_test.dart';
import 'package:universities_app/core/error/data_failure.dart';

void main() {
  group('NetworkRequestFailure', () {
    test('uses default message and statusCode', () {
      const failure = NetworkRequestFailure();

      expect(failure.message, 'A network error occurred.');
      expect(failure.statusCode, isNull);
    });

    test('equality includes statusCode', () {
      const a = NetworkRequestFailure(message: 'down', statusCode: 503);
      const b = NetworkRequestFailure(message: 'down', statusCode: 503);
      const c = NetworkRequestFailure(message: 'down', statusCode: 502);

      expect(a, equals(b));
      expect(a, isNot(equals(c)));
    });
  });

  group('EmptyResponseFailure', () {
    test('uses default message', () {
      const failure = EmptyResponseFailure();

      expect(failure.message, 'Empty response body.');
    });
  });

  group('InvalidJsonFailure', () {
    test('stores custom message', () {
      const failure = InvalidJsonFailure(message: 'bad');

      expect(failure.message, 'bad');
    });
  });

  group('UnexpectedJsonShapeFailure', () {
    test('uses default message', () {
      const failure = UnexpectedJsonShapeFailure();

      expect(failure.message, 'Unexpected JSON shape.');
    });
  });
}

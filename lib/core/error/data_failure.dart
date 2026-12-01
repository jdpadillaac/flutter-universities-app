import 'package:universities_app/core/error/failure.dart';

sealed class DataFailure extends Failure {
  const DataFailure({required super.message});
}

final class NetworkRequestFailure extends DataFailure {
  const NetworkRequestFailure({
    super.message = 'A network error occurred.',
    this.statusCode,
  });

  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

final class EmptyResponseFailure extends DataFailure {
  const EmptyResponseFailure({super.message = 'Empty response body.'});
}

final class InvalidJsonFailure extends DataFailure {
  const InvalidJsonFailure({super.message = 'Failed to parse JSON.'});
}

final class UnexpectedJsonShapeFailure extends DataFailure {
  const UnexpectedJsonShapeFailure({super.message = 'Unexpected JSON shape.'});
}

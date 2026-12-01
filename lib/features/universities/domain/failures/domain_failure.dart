import 'package:universities_app/core/error/data_failure.dart';
import 'package:universities_app/core/error/failure.dart';

sealed class DomainFailure extends Failure {
  const DomainFailure({required super.message, this.cause});

  final DataFailure? cause;

  @override
  List<Object?> get props => [message, cause];
}

final class UniversitiesUnavailableFailure extends DomainFailure {
  const UniversitiesUnavailableFailure({
    super.message = 'Universities are unavailable.',
    super.cause,
  });
}

final class UniversitiesDataCorruptedFailure extends DomainFailure {
  const UniversitiesDataCorruptedFailure({
    super.message = 'Universities data is corrupted.',
    super.cause,
  });
}

final class UniversityNotFoundFailure extends DomainFailure {
  const UniversityNotFoundFailure({
    super.message = 'University was not found.',
    super.cause,
  });
}

final class InvalidPageFailure extends DomainFailure {
  const InvalidPageFailure({super.message = 'page must be >= 0', super.cause});
}

final class InvalidPageSizeFailure extends DomainFailure {
  const InvalidPageSizeFailure({
    super.message = 'pageSize must be > 0',
    super.cause,
  });
}

final class ImagePermissionDeniedFailure extends DomainFailure {
  const ImagePermissionDeniedFailure({
    super.message = 'Camera or gallery permission was denied.',
    super.cause,
  });
}

final class CameraUnavailableFailure extends DomainFailure {
  const CameraUnavailableFailure({
    super.message = 'Camera is not available.',
    super.cause,
  });
}

final class ImagePickFailure extends DomainFailure {
  const ImagePickFailure({
    super.message = 'Failed to pick image.',
    super.cause,
  });
}

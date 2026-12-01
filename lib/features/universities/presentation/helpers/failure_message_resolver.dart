import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';
import 'package:universities_app/l10n/generated/app_localizations.dart';

mixin FailureMessageResolver {
  String messageFor(DomainFailure failure, AppLocalizations l10n) {
    return switch (failure) {
      UniversitiesUnavailableFailure() => l10n.failureNetwork,
      UniversitiesDataCorruptedFailure() => l10n.failureParsing,
      UniversityNotFoundFailure() => l10n.failureNotFound,
      InvalidPageFailure() => l10n.failureUnexpected,
      InvalidPageSizeFailure() => l10n.failureUnexpected,
      ImagePickFailure() => l10n.failureUnexpected,
      ImagePermissionDeniedFailure() => l10n.failurePermissionDenied,
      CameraUnavailableFailure() => l10n.failureCameraUnavailable,
    };
  }
}

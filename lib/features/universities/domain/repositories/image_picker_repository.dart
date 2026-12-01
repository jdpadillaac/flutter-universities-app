import 'package:oxidized/oxidized.dart';
import 'package:universities_app/features/universities/domain/entities/image_origin.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';

abstract interface class ImagePickerRepository {
  Future<Result<String?, DomainFailure>> pick(ImageOrigin origin);
}

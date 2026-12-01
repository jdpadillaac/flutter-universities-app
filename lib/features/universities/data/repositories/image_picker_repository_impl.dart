import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:oxidized/oxidized.dart';
import 'package:universities_app/features/universities/domain/entities/image_origin.dart';
import 'package:universities_app/features/universities/domain/failures/domain_failure.dart';
import 'package:universities_app/features/universities/domain/repositories/image_picker_repository.dart';

@LazySingleton(as: ImagePickerRepository)
class ImagePickerRepositoryImpl implements ImagePickerRepository {
  ImagePickerRepositoryImpl(this._picker);

  final ImagePicker _picker;

  static const _permissionDeniedCodes = {
    'camera_access_denied',
    'photo_access_denied',
  };

  @override
  Future<Result<String?, DomainFailure>> pick(ImageOrigin origin) async {
    final imageSource = switch (origin) {
      ImageOrigin.camera => ImageSource.camera,
      ImageOrigin.gallery => ImageSource.gallery,
    };

    try {
      final file = await _picker.pickImage(source: imageSource);
      if (file == null) {
        return const Ok(null);
      }
      return Ok(file.path);
    } on PlatformException catch (error) {
      return Err(_mapPlatformException(error));
    }
  }

  DomainFailure _mapPlatformException(PlatformException error) {
    if (_permissionDeniedCodes.contains(error.code)) {
      return const ImagePermissionDeniedFailure();
    }
    if (error.code == 'no_available_camera') {
      return const CameraUnavailableFailure();
    }
    return ImagePickFailure(message: error.message ?? 'Failed to pick image.');
  }
}

import 'dart:convert';

import 'package:image_picker/image_picker.dart';

/// Opens the camera (front lens) and returns a compressed JPEG.
class CameraService {
  final ImagePicker _picker = ImagePicker();

  /// `null` when the person cancels.
  Future<XFile?> takeSelfie() => _picker.pickImage(
    source: ImageSource.camera,
    preferredCameraDevice: CameraDevice.front,
    maxWidth: 720,
    imageQuality: 60,
  );

  /// Any proof photo (back lens).
  Future<XFile?> takePhoto() => _picker.pickImage(source: ImageSource.camera, maxWidth: 1080, imageQuality: 65);

  static Future<String> dataUrl(XFile f) async => 'data:image/jpeg;base64,${base64Encode(await f.readAsBytes())}';
}

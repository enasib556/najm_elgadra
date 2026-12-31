import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hr/core/widgets/camera/camera_screen.dart';

/// Photos are taken inside the app. The phone's own camera is another app:
/// Android may close ours behind it, and the photo and the punch are lost.
abstract final class CameraService {
  /// Front lens first, can be flipped. `null` when the person cancels.
  static Future<XFile?> takeSelfie(BuildContext context) => _open(context, selfie: true);

  /// Any proof photo (back lens first, can be flipped).
  static Future<XFile?> takePhoto(BuildContext context) => _open(context, selfie: false);

  static Future<XFile?> _open(BuildContext context, {required bool selfie}) => Navigator.of(
    context,
    rootNavigator: true,
  ).push<XFile>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => CameraScreen(selfie: selfie)));

  /// The phone's camera app: only when the in-app camera cannot start.
  static Future<XFile?> systemCamera({required bool selfie}) => ImagePicker().pickImage(
    source: ImageSource.camera,
    preferredCameraDevice: selfie ? CameraDevice.front : CameraDevice.rear,
    maxWidth: selfie ? 720 : 1080,
    imageQuality: 60,
  );

  static Future<String> dataUrl(XFile f) async => 'data:image/jpeg;base64,${base64Encode(await f.readAsBytes())}';
}

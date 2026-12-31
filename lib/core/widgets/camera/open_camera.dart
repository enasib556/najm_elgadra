import 'package:camera/camera.dart';

/// Starts the wanted lens (or the only one). Returns the ready controller,
/// or the error code: `CameraAccess…` when the permission was refused.
Future<(CameraController?, String?)> openCamera({required bool front, required ResolutionPreset size}) async {
  CameraController? c;
  try {
    final all = await availableCameras();
    if (all.isEmpty) return (null, 'NoCamera');
    final want = front ? CameraLensDirection.front : CameraLensDirection.back;
    final lens = all.firstWhere((x) => x.lensDirection == want, orElse: () => all.first);
    c = CameraController(lens, size, enableAudio: false);
    await c.initialize();
    return (c, null);
  } catch (e) {
    await c?.dispose();
    return (null, e is CameraException ? e.code : 'unknown');
  }
}

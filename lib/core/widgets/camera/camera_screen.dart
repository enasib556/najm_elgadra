import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/widgets/camera/camera_controls.dart';
import 'package:hr/core/widgets/camera/camera_problem.dart';
import 'package:hr/core/widgets/camera/open_camera.dart';

/// Full-screen camera: take → check → use. Pops with the photo, or `null`.
class CameraScreen extends StatefulWidget {
  /// Opens on the front lens and takes a smaller photo.
  final bool selfie;

  const CameraScreen({super.key, required this.selfie});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with WidgetsBindingObserver {
  CameraController? _camera;
  late bool _front = widget.selfie;
  XFile? _shot;
  String? _error;
  bool _busy = false;

  /// Only the newest start may use its result.
  int _run = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _run++;
    _camera?.dispose();
    super.dispose();
  }

  /// Another app may need the lens: release it, and take it back on return.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused && _camera != null) {
      _stop();
    } else if (state == AppLifecycleState.resumed && _camera == null && _shot == null && !_busy) {
      _start();
    }
  }

  void _stop() {
    final old = _camera;
    _run++;
    setState(() {
      _camera = null;
      _busy = false;
    });
    old?.dispose();
  }

  Future<void> _start() async {
    final run = ++_run;
    setState(() {
      _busy = true;
      _error = null;
    });
    // The selfie travels over weak site connections: keep it small.
    final size = widget.selfie ? ResolutionPreset.medium : ResolutionPreset.high;
    final (c, error) = await openCamera(front: _front, size: size);
    if (!mounted || run != _run) {
      await c?.dispose();
      return;
    }
    setState(() {
      _camera = c;
      _error = error;
      _busy = false;
    });
  }

  Future<void> _take() async {
    final c = _camera;
    if (c == null || _busy) return;
    setState(() => _busy = true);
    XFile? shot;
    try {
      shot = await c.takePicture();
    } catch (_) {
      // Stays on the preview, ready for another try.
    }
    if (!mounted) return;
    setState(() {
      _shot = shot;
      _busy = false;
    });
  }

  void _retake() {
    setState(() => _shot = null);
    if (_camera == null) _start();
  }

  void _flip() {
    _front = !_front;
    _stop();
    _start();
  }

  Future<void> _useSystemCamera() async {
    final f = await CameraService.systemCamera(selfie: widget.selfie);
    if (f != null && mounted) Navigator.of(context).pop(f);
  }

  @override
  Widget build(BuildContext context) {
    final camera = _camera, shot = _shot;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _error != null
            ? CameraProblem(code: _error!, onRetry: _start, onSystemCamera: _useSystemCamera)
            : Column(
                children: [
                  Expanded(
                    child: Center(
                      child: shot != null
                          ? Image.file(File(shot.path))
                          : (camera == null ? const CircularProgressIndicator() : CameraPreview(camera)),
                    ),
                  ),
                  CameraControls(
                    faceHint: widget.selfie && _front,
                    taken: shot != null,
                    onTake: camera == null || _busy ? null : _take,
                    onFlip: _busy ? null : _flip,
                    onRetake: _retake,
                    onUse: () => Navigator.of(context).pop(shot),
                  ),
                ],
              ),
      ),
    );
  }
}

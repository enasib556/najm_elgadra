import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';

import 'package:hr/core/local_storage/secure_cache.dart';

/// Stable per-install device id (kept in secure storage) + model name.
class DeviceService {
  static const _key = 'deviceId';
  String? _id;
  String? _model;

  Future<String> id() async {
    if (_id != null) return _id!;
    var v = await SecureCache.getData(key: _key);
    if (v == null) {
      final r = Random.secure();
      v = 'NAJM-${List.generate(16, (_) => r.nextInt(16).toRadixString(16)).join().toUpperCase()}';
      await SecureCache.setData(key: _key, value: v);
    }
    return _id = v;
  }

  Future<String> model() async {
    if (_model != null) return _model!;
    try {
      final info = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final a = await info.androidInfo;
        return _model = '${a.manufacturer} ${a.model}';
      }
      if (Platform.isIOS) return _model = (await info.iosInfo).utsname.machine;
    } catch (_) {}
    return _model = Platform.operatingSystem;
  }
}

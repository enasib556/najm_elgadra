import 'package:flutter/foundation.dart';

import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/local_storage/secure_cache.dart';
import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/core/services/device_service.dart';

/// Sends `me/requests/device` for this phone on its own, once per account
/// and device, so nobody has to look for a button on the punch screen.
class DeviceBinding {
  final ApiService _api;
  final DeviceService _device;

  DeviceBinding(this._api, this._device);

  static const _settled = {'approved', 'active', 'bound', 'pending'};

  /// [force] = a fresh login, or the server refused a punch with
  /// `DEVICE_NOT_BOUND`: always sent. On app resume it is sent only while
  /// the phone has no request yet.
  Future<void> ensure(UserModel user, {bool force = false}) async {
    final id = await _device.id();
    final key = 'deviceRequest:${user.id}:$id';
    if (!force) {
      if (_settled.contains(user.deviceStatus) || await SecureCache.getData(key: key) != null) {
        debugPrint('device request skipped (status: ${user.deviceStatus})');
        return;
      }
    }
    final model = await _device.model();
    debugPrint('device request → ${EndPoints.device}');
    final r = await guard(() => _api.postRaw(endPoint: EndPoints.device, data: {'deviceId': id, 'model': model}));
    final sent = r.when(success: (_) => true, failure: (f) => !f.isNetwork);
    if (sent) await SecureCache.setData(key: key, value: '1');
  }
}

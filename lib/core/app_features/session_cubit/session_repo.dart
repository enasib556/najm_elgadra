import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/networking/api_guard.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';

class LoginResult {
  final String token;
  final UserModel user;
  final String workspace;

  const LoginResult(this.token, this.user, this.workspace);
}

/// Session endpoints (`auth/*`).
class SessionRepo {
  final ApiService _api;

  SessionRepo(this._api);

  /// [deviceId] / [deviceName] (the model) tie the session to this phone.
  Future<ApiResult<LoginResult>> login(String identifier, String password, {String? deviceId, String? deviceName}) =>
      guard(() async {
        final d = await _api.postData(
          endPoint: EndPoints.login,
          data: {'identifier': identifier, 'password': password, 'device_id': ?deviceId, 'device_name': ?deviceName},
        );
        return LoginResult(
          d['token'] as String,
          UserModel.fromJson(Map<String, dynamic>.from(d['user']), d['permissions'] as List?),
          (d['workspace'] ?? 'mobile').toString(),
        );
      });

  Future<ApiResult<UserModel>> me() => guard(() async {
    final d = await _api.getData(endPoint: EndPoints.me);
    return UserModel.fromJson(Map<String, dynamic>.from(d['user']), d['permissions'] as List?);
  });

  Future<ApiResult<String?>> forgotPassword(String identifier) => guard(() async {
    final r = await _api.postRaw(endPoint: EndPoints.forgotPassword, data: {'identifier': identifier});
    return r['message'] as String?;
  });

  Future<ApiResult<String?>> resetPassword(String identifier, String code, String newPassword) => guard(() async {
    final r = await _api.postRaw(
      endPoint: EndPoints.resetPassword,
      data: {'identifier': identifier, 'code': code, 'newPassword': newPassword},
    );
    return r['message'] as String?;
  });

  Future<ApiResult<String?>> changePassword(String current, String next) => guard(() async {
    final r = await _api.postRaw(
      endPoint: EndPoints.changePassword,
      data: {'currentPassword': current, 'newPassword': next},
    );
    return r['message'] as String?;
  });

  Future<void> logout() => guard(() => _api.postData(endPoint: EndPoints.logout));
}

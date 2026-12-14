import 'package:hr/core/app_features/session_cubit/session_repo.dart';

/// `DEVICE_NOT_REGISTERED` on login: the server already raised the request.
class DeviceBlock {
  final String message;
  final String? requestCode;
  final bool alreadyAsked;

  const DeviceBlock(this.message, {this.requestCode, this.alreadyAsked = false});
}

class LoginState {
  final bool loading;
  final String? error;
  final LoginResult? result;
  final DeviceBlock? device;

  const LoginState({this.loading = false, this.error, this.result, this.device});
}

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_repo.dart';
import 'package:hr/core/services/device_service.dart';
import 'package:hr/features/auth/logic/login_cubit/login_state.dart';

/// `auth/login`: the server tells which of the three roles the person is.
class LoginCubit extends Cubit<LoginState> {
  final SessionRepo _repo;
  final DeviceService? _device;

  LoginCubit(this._repo, [this._device]) : super(const LoginState());

  final codeController = TextEditingController();
  final passwordController = TextEditingController();

  /// [emptyMessage] / [dashboardMessage] come from l10n.
  Future<void> login({required String emptyMessage, required String dashboardMessage}) async {
    if (state.loading) return;
    final id = codeController.text.trim();
    final pw = passwordController.text;
    if (id.isEmpty || pw.isEmpty) return emit(LoginState(error: emptyMessage));
    emit(const LoginState(loading: true));
    final r = await _repo.login(id, pw, deviceId: await _device?.id(), deviceName: await _device?.model());
    if (isClosed) return;
    r.when(
      success: (res) => emit(res.workspace == 'mobile' ? LoginState(result: res) : LoginState(error: dashboardMessage)),
      failure: (f) {
        final e = f.errors is List && (f.errors as List).isNotEmpty ? (f.errors as List).first : null;
        final m = e is Map ? e : const {};
        // Any device refusal (not registered, bound to another phone, …).
        final device = (f.code ?? '').startsWith('DEVICE_') || m['field'] == 'device_id';
        if (!device) return emit(LoginState(error: f.getAllError()));
        emit(
          LoginState(
            device: DeviceBlock(
              f.message,
              requestCode: m['requestCode']?.toString(),
              alreadyAsked: m['alreadyAsked'] == true,
            ),
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    codeController.dispose();
    passwordController.dispose();
    return super.close();
  }
}

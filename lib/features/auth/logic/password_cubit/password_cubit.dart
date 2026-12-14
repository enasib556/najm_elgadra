import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_repo.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/features/auth/logic/password_cubit/password_state.dart';

/// Forgot → reset password, and the forced change after an HR reset.
class PasswordCubit extends Cubit<PasswordState> {
  final SessionRepo _repo;

  PasswordCubit(this._repo) : super(const PasswordState());

  final identifier = TextEditingController();
  final code = TextEditingController();
  final current = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  /// Returns the l10n key of a local validation error, or null.
  String? validateNew() {
    if (password.text.length < 6) return 'short';
    if (password.text != confirm.text) return 'mismatch';
    return null;
  }

  Future<void> sendCode() async {
    if (identifier.text.trim().isEmpty || state.loading) return;
    emit(PasswordState(loading: true, step: state.step));
    _finish(await _repo.forgotPassword(identifier.text.trim()), next: 1);
  }

  Future<void> reset() async {
    if (state.loading) return;
    emit(PasswordState(loading: true, step: state.step));
    _finish(await _repo.resetPassword(identifier.text.trim(), code.text.trim(), password.text), next: 1, done: true);
  }

  Future<void> change() async {
    if (state.loading) return;
    emit(const PasswordState(loading: true));
    _finish(await _repo.changePassword(current.text, password.text), next: 0, done: true);
  }

  void showError(String message) => emit(PasswordState(step: state.step, error: message));

  void _finish(ApiResult<String?> r, {required int next, bool done = false}) {
    if (isClosed) return;
    r.when(
      success: (m) => emit(PasswordState(step: next, info: m, done: done)),
      failure: (f) => emit(PasswordState(step: state.step, error: f.getAllError())),
    );
  }

  @override
  Future<void> close() {
    for (final c in [identifier, code, current, password, confirm]) {
      c.dispose();
    }
    return super.close();
  }
}

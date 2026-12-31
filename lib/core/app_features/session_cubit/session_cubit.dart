import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_repo.dart';
import 'package:hr/core/app_features/session_cubit/session_state.dart';
import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/local_storage/secure_cache.dart';
import 'package:hr/core/services/device_binding.dart';

/// App-wide session: the signed-in person and today's punch status.
class SessionCubit extends Cubit<SessionState> {
  final SessionRepo _repo;
  final DeviceBinding? _binding;

  SessionCubit(this._repo, [this._binding]) : super(const SessionState());

  /// Asks for this phone in the background; never blocks sign-in.
  void _bind(UserModel user, {bool login = false}) {
    final b = _binding;
    if (b != null) unawaited(b.ensure(user, force: login));
  }

  /// Reads the stored token and re-loads the person. `false` = go to login.
  /// Only a 401 ends the session: with no connection or a server error the
  /// last known person is used, and the screens show their own retry.
  Future<bool> restore() async {
    VariablesCache.token ??= await SecureCache.getData(key: StorageKeys.token);
    if (VariablesCache.token == null) return false;
    final r = await _repo.me();
    return r.when<FutureOr<bool>>(
      success: (user) {
        emit(SessionState(user: user));
        _bind(user);
        return true;
      },
      failure: (f) async {
        if (f.isUnauthorized) {
          await _clearToken();
          return false;
        }
        final user = await _repo.cachedUser();
        if (user == null) return false;
        emit(SessionState(user: user));
        return true;
      },
    );
  }

  Future<void> signIn(String token, UserModel user) async {
    VariablesCache.token = token;
    await SecureCache.setData(key: StorageKeys.token, value: token);
    emit(SessionState(user: user));
    _bind(user, login: true);
  }

  /// Widget tests only: sets the person without touching secure storage.
  @visibleForTesting
  void debugSet(UserModel user) => emit(SessionState(user: user));

  /// Re-reads the person (after a profile or device change).
  Future<void> refresh() async {
    final r = await _repo.me();
    r.when(
      success: (u) => emit(state.copyWith(user: u)),
      failure: (_) {},
    );
  }

  Future<void> signOut({bool callServer = true}) async {
    if (callServer && VariablesCache.token != null) await _repo.logout();
    await _clearToken();
    emit(const SessionState());
  }

  void setPunchedIn(bool value) => emit(state.copyWith(punchedIn: value));

  Future<void> _clearToken() async {
    VariablesCache.token = null;
    await SecureCache.removeData(key: StorageKeys.token);
    await SecureCache.removeData(key: StorageKeys.profile);
  }
}

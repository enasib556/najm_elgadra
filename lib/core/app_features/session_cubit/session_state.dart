import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';

class SessionState {
  final UserModel? user;
  final bool punchedIn;

  const SessionState({this.user, this.punchedIn = false});

  bool get signedIn => user != null;
  UserRole get role => user?.role ?? UserRole.employee;

  SessionState copyWith({UserModel? user, bool? punchedIn}) =>
      SessionState(user: user ?? this.user, punchedIn: punchedIn ?? this.punchedIn);
}

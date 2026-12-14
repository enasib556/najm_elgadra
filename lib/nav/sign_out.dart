import 'package:flutter/material.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';
import 'package:hr/nav/nav_cubit.dart';

/// Clears every session-wide cubit (another person may sign in next).
void resetSessionData() {
  getIt<HomeCubit>().reset();
  getIt<TeamCubit>().reset();
  getIt<RequestsCubit>().reset();
  getIt<NavCubit>().reset();
}

/// Logs out on the server, clears local data and returns to login.
Future<void> signOut(BuildContext context, {bool callServer = true}) async {
  final nav = Navigator.of(context);
  await getIt<SessionCubit>().signOut(callServer: callServer);
  resetSessionData();
  if (nav.mounted) nav.context.pushNamedAndRemoveUntil(Routes.loginScreen);
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/app_router.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/my_app.dart';
import 'package:hr/nav/nav_cubit.dart';
import 'package:hr/nav/nav_tab.dart';

/// Opens every screen (as each role) at the 390x844 design size and fails on
/// any framework error (overflow, bad layout, missing provider).
void main() {
  setUpAll(diInit);

  Future<void> boot(WidgetTester t, UserRole role) async {
    t.view.physicalSize = const Size(390, 844);
    t.view.devicePixelRatio = 1;
    getIt<SessionCubit>().debugSet(UserModel(id: 't', code: 'EMP-0001', name: 'مستخدم الاختبار', role: role));
    await t.pumpWidget(MyApp(appRouter: AppRouter()));
    await t.pump(const Duration(milliseconds: 100));
    navigatorKey.currentState!.pushNamedAndRemoveUntil(Routes.navScreen, (_) => false);
    await t.pump(const Duration(seconds: 1));
  }

  for (final role in UserRole.values) {
    testWidgets('tabs render for ${role.name}', (t) async {
      await boot(t, role);
      for (final tab in NavTabs.of(role).where((x) => x != NavTab.punch)) {
        getIt<NavCubit>().select(tab);
        await t.pump(const Duration(seconds: 1));
      }
      getIt<NavCubit>().select(NavTab.home);
      await t.pump(const Duration(seconds: 3));
    });
  }

  const routes = [
    Routes.punchScreen,
    Routes.scheduleScreen,
    Routes.correctionScreen,
    Routes.leaveScreen,
    Routes.otherRequestScreen,
    Routes.sitesScreen,
    Routes.inboxScreen,
    Routes.notificationsScreen,
    Routes.teamScreen,
    Routes.manualScreen,
    Routes.extrasScreen,
    Routes.rentalScreen,
    Routes.stopRentalScreen,
    Routes.safetyScreen,
    Routes.equipmentScreen,
    Routes.addRentalScreen,
    Routes.forgotPasswordScreen,
    Routes.loginScreen,
  ];
  for (final r in routes) {
    testWidgets('route $r renders', (t) async {
      await boot(t, UserRole.engineer);
      navigatorKey.currentState!.pushNamed(r);
      await t.pump(const Duration(seconds: 4));
      await t.pump(const Duration(seconds: 4));
      navigatorKey.currentState!.pop();
      await t.pump(const Duration(seconds: 1));
    });
  }
}

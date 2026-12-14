// Dev tool: renders screens to PNG for visual review (not part of the suite).
// Run: flutter test tool/render_screens_test.dart --dart-define=OUT=<dir>
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/app_router.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/my_app.dart';
import 'package:hr/nav/nav_cubit.dart';
import 'package:hr/nav/nav_tab.dart';

const out = String.fromEnvironment('OUT');
const w = 0.0 + int.fromEnvironment('W', defaultValue: 390);
const h = 0.0 + int.fromEnvironment('H', defaultValue: 844);

Future<void> font(String family, List<String> files) async {
  final l = FontLoader(family);
  for (final f in files) {
    l.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
  }
  await l.load();
}

void main() {
  setUpAll(() async {
    diInit();
    const w = ['Regular', 'Medium', 'SemiBold', 'Bold'];
    await font(AppTextStyle.family, [for (final x in w) 'assets/fonts/IBMPlexSansArabic-$x.ttf']);
    await font(AppTextStyle.fallback.first, [for (final x in w) 'assets/fonts/IBMPlexSans-$x.ttf']);
    await font('MaterialIcons', ['C:/src/flutter/bin/cache/artifacts/material_fonts/materialicons-regular.otf']);
  });

  Future<void> shot(WidgetTester t, String name) async {
    // ignore: avoid_print
    print(
      "$name: ${t.allElements.map((e) => e.widget.runtimeType.toString()).where((n) => n.endsWith("Screen")).toSet()}",
    );
    for (var i = 0; i < 6; i++) {
      await t.runAsync(() => Future.delayed(const Duration(milliseconds: 150)));
      await t.pump(const Duration(milliseconds: 600));
    }
    final ro = t.binding.renderViews.first;
    // ignore: invalid_use_of_protected_member
    final layer = ro.debugLayer! as OffsetLayer;
    await t.runAsync(() async {
      final img = await layer.toImage(Offset.zero & Size(w, h), pixelRatio: 1);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      File('$out/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  Future<void> boot(WidgetTester t, UserRole role) async {
    t.view.physicalSize = const Size(w, h);
    t.view.devicePixelRatio = 1;
    // ignore: invalid_use_of_visible_for_testing_member
    getIt<SessionCubit>().debugSet(UserModel(id: 't', code: 'EMP-0001', name: 'مستخدم الاختبار', role: role));
    await t.pumpWidget(MyApp(appRouter: AppRouter()));
    await t.pump(const Duration(milliseconds: 3000));
  }

  testWidgets('splash', (t) async {
    await boot(t, UserRole.employee);
    await shot(t, "00_login");
    navigatorKey.currentState!.pushNamedAndRemoveUntil(Routes.navScreen, (_) => false);
    await t.pump(const Duration(seconds: 1));
  });

  for (final role in UserRole.values) {
    testWidgets('tabs ${role.name}', (t) async {
      await boot(t, role);
      navigatorKey.currentState!.pushNamedAndRemoveUntil(Routes.navScreen, (_) => false);
      await t.pump(const Duration(seconds: 1));
      for (final tab in NavTabs.of(role).where((x) => x != NavTab.punch)) {
        getIt<NavCubit>().select(tab);
        await t.pump(const Duration(seconds: 2));
        await shot(t, '1_${role.name}_${tab.name}');
      }
    });
  }

  const routes = [
    Routes.loginScreen,
    Routes.forgotPasswordScreen,
    Routes.punchScreen,
    Routes.scheduleScreen,
    Routes.correctionScreen,
    Routes.leaveScreen,
    Routes.otherRequestScreen,
    Routes.sitesScreen,
    Routes.inboxScreen,
    Routes.teamScreen,
    Routes.manualScreen,
    Routes.extrasScreen,
    Routes.rentalScreen,
    Routes.stopRentalScreen,
    Routes.safetyScreen,
    Routes.equipmentScreen,
  ];
  for (var i = 0; i < routes.length; i++) {
    testWidgets('route ${routes[i]}', (t) async {
      await boot(t, UserRole.engineer);
      navigatorKey.currentState!.pushNamedAndRemoveUntil(Routes.navScreen, (_) => false);
      await t.pump(const Duration(seconds: 1));
      navigatorKey.currentState!.pushNamed(routes[i]);
      await t.pump(const Duration(seconds: 3));
      await shot(t, '2_${i.toString().padLeft(2, '0')}${routes[i].replaceAll('/', '_')}');
      navigatorKey.currentState!.pop();
      await t.pump(const Duration(seconds: 1));
    });
  }
}

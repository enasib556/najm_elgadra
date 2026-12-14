import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/features/splash/ui/widgets/animated_logo.dart';
import 'package:hr/features/splash/ui/widgets/splash_loading_bar.dart';
import 'package:hr/features/splash/ui/widgets/splash_titles.dart';
import 'package:hr/nav/nav_cubit.dart';
import 'package:hr/nav/nav_tab.dart';

/// M01 — plays 2.3 s while the stored session is restored, then routes.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _route();
  }

  Future<void> _route() async {
    final results = await Future.wait([
      getIt<SessionCubit>().restore(),
      Future.delayed(const Duration(milliseconds: 2300), () => true),
    ]);
    if (!mounted) return;
    final user = getIt<SessionCubit>().state.user;
    if (results.first && user != null) {
      getIt<NavCubit>().select(NavTab.home);
      context.pushNamedAndRemoveUntil(user.mustChangePassword ? Routes.changePasswordScreen : Routes.navScreen);
    } else {
      context.pushNamedAndRemoveUntil(Routes.loginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColor.navy,
        body: Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AnimatedLogo(size: 108),
                SizedBox(height: 18.h),
                const SplashTitles(),
              ],
            ),
            Positioned(
              bottom: 90.h + MediaQuery.paddingOf(context).bottom,
              child: const Center(child: SplashLoadingBar()),
            ),
          ],
        ),
      ),
    );
  }
}

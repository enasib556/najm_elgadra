import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/routing/slide_page_route.dart';
import 'package:hr/features/auth/logic/login_cubit/login_cubit.dart';
import 'package:hr/features/auth/logic/password_cubit/password_cubit.dart';
import 'package:hr/features/auth/ui/screens/forgot_password_screen.dart';
import 'package:hr/features/auth/ui/screens/login_screen.dart';
import 'package:hr/features/splash/ui/screens/splash_screen.dart';
import 'package:hr/nav_screen.dart';

Route? authRoutes(RouteSettings s) {
  Route page(Widget w) => SlidePageRoute(page: w, settings: s);
  return switch (s.name) {
    Routes.splashScreen => page(const SplashScreen()),
    Routes.loginScreen => page(BlocProvider(create: (_) => getIt<LoginCubit>(), child: const LoginScreen())),
    Routes.forgotPasswordScreen => page(
      BlocProvider(create: (_) => getIt<PasswordCubit>(), child: const ForgotPasswordScreen()),
    ),
    Routes.changePasswordScreen => page(
      BlocProvider(create: (_) => getIt<PasswordCubit>(), child: const ForgotPasswordScreen(change: true)),
    ),
    Routes.navScreen => page(const NavScreen()),
    _ => null,
  };
}

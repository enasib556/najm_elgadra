import 'package:flutter/material.dart';

import 'package:hr/core/routing/routes/auth_routes.dart';
import 'package:hr/core/routing/routes/employee_routes.dart';
import 'package:hr/core/routing/routes/engineer_routes.dart';
import 'package:hr/core/routing/slide_page_route.dart';
import 'package:hr/features/splash/ui/screens/splash_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    return authRoutes(settings) ??
        employeeRoutes(settings) ??
        engineerRoutes(settings) ??
        SlidePageRoute(page: const SplashScreen(), settings: settings);
  }
}

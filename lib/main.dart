import 'package:flutter/material.dart';

import 'package:hr/core/routing/app_router.dart';
import 'package:hr/core/services/services_initializer.dart';
import 'package:hr/my_app.dart';

Future<void> main() async {
  await ServicesInitializer.init();
  runApp(MyApp(appRouter: AppRouter()));
}

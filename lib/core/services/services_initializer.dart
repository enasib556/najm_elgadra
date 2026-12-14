import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/local_storage/cache_helper.dart';
import 'package:hr/core/local_storage/secure_cache.dart';

abstract final class ServicesInitializer {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    // Phones are portrait-only; tablets may rotate (layout is width-capped).
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    if (view.physicalSize.shortestSide / view.devicePixelRatio < 600) {
      await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    }
    // Date names (ar / en) are formatted in repositories, before any widget.
    await initializeDateFormatting();
    await CacheHelper.init();
    VariablesCache.languageCode = CacheHelper.getString(StorageKeys.languageCode) ?? 'ar';
    VariablesCache.token = await SecureCache.getData(key: StorageKeys.token);
    diInit();
  }
}

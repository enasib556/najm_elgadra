import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/settings_cubit/settings_state.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/local_storage/cache_helper.dart';
import 'package:hr/core/theming/app_color.dart';

/// Language (ar / en) and theme (light / dark), saved on the device.
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(_load());

  static SettingsState _load() {
    final dark = CacheHelper.getString(StorageKeys.themeMode) == 'dark';
    AppColor.dark = dark;
    return SettingsState(locale: Locale(VariablesCache.languageCode ?? 'ar'), dark: dark);
  }

  Future<void> setLanguage(String code) async {
    if (code == state.locale.languageCode) return;
    VariablesCache.languageCode = code;
    await CacheHelper.setString(StorageKeys.languageCode, code);
    emit(SettingsState(locale: Locale(code), dark: state.dark));
  }

  Future<void> setDark(bool dark) async {
    if (dark == state.dark) return;
    AppColor.dark = dark;
    await CacheHelper.setString(StorageKeys.themeMode, dark ? 'dark' : 'light');
    emit(SettingsState(locale: state.locale, dark: dark));
  }
}

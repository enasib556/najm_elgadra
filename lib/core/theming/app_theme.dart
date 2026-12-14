import 'package:flutter/material.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

abstract final class AppTheme {
  /// Built from [AppColor] — follows `AppColor.dark`.
  static ThemeData get current {
    final dark = AppColor.dark;
    final scheme = (dark ? const ColorScheme.dark() : const ColorScheme.light()).copyWith(
      primary: dark ? AppColor.navyText : AppColor.navy,
      onPrimary: dark ? AppColor.navy : AppColor.white,
      secondary: AppColor.red,
      onSecondary: AppColor.white,
      error: AppColor.red,
      surface: AppColor.card,
      onSurface: AppColor.ink,
      onSurfaceVariant: AppColor.muted,
      outline: AppColor.line,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: dark ? Brightness.dark : Brightness.light,
      fontFamily: AppTextStyle.family,
      fontFamilyFallback: AppTextStyle.fallback,
      scaffoldBackgroundColor: AppColor.background,
      splashFactory: InkRipple.splashFactory,
      colorScheme: scheme,
      textSelectionTheme: TextSelectionThemeData(cursorColor: AppColor.navyText),
    );
  }
}

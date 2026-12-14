import 'package:flutter/material.dart';

class SettingsState {
  final Locale locale;
  final bool dark;

  const SettingsState({required this.locale, required this.dark});

  bool get isArabic => locale.languageCode == 'ar';
}

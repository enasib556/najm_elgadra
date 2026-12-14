import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/l10n/app_localizations.dart';

extension Navigation on BuildContext {
  Future<dynamic> pushNamed(String route, {Object? arguments}) =>
      Navigator.of(this).pushNamed(route, arguments: arguments);
  Future<dynamic> pushReplacementNamed(String route, {Object? arguments}) =>
      Navigator.of(this).pushReplacementNamed(route, arguments: arguments);
  Future<dynamic> pushNamedAndRemoveUntil(String route, {Object? arguments}) =>
      Navigator.of(this).pushNamedAndRemoveUntil(route, (_) => false, arguments: arguments);
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
}

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Current UI language code (`ar` / `en`).
  String get lang => Localizations.localeOf(this).languageCode;
}

extension Distance on double {
  Widget get height => SizedBox(height: h);
  Widget get width => SizedBox(width: w);
}

extension BorderRadiusExtension on num {
  BorderRadius get radius => BorderRadius.circular(toDouble().r);
}

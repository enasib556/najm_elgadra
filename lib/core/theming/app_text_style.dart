import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// Naming: font{size}W{weight}. Default color = ink; use copyWith(color:).
abstract final class AppTextStyle {
  /// Arabic glyphs come from [family]; Latin letters/digits from [fallback].
  static const String family = 'IBMPlexSansArabic';
  static const List<String> fallback = ['IBMPlexSans'];

  static TextStyle _s(double size, FontWeight w) => TextStyle(
    fontFamily: family,
    fontFamilyFallback: fallback,
    fontSize: size.sp,
    fontWeight: w,
    color: AppColor.ink,
  );

  static TextStyle get font30W700 => _s(30, FontWeight.w700);
  static TextStyle get font28W700 => _s(28, FontWeight.w700);
  static TextStyle get font24W700 => _s(24, FontWeight.w700);
  static TextStyle get font22W700 => _s(22, FontWeight.w700);
  static TextStyle get font20W700 => _s(20, FontWeight.w700);
  static TextStyle get font19W700 => _s(19, FontWeight.w700);
  static TextStyle get font18W700 => _s(18, FontWeight.w700);
  static TextStyle get font17W700 => _s(17, FontWeight.w700);
  static TextStyle get font16W700 => _s(16, FontWeight.w700);
  static TextStyle get font16W400 => _s(16, FontWeight.w400);
  static TextStyle get font15W700 => _s(15, FontWeight.w700);
  static TextStyle get font15W600 => _s(15, FontWeight.w600);
  static TextStyle get font15W400 => _s(15, FontWeight.w400);
  static TextStyle get font14_5W700 => _s(14.5, FontWeight.w700);
  static TextStyle get font14_5W600 => _s(14.5, FontWeight.w600);
  static TextStyle get font14W700 => _s(14, FontWeight.w700);
  static TextStyle get font14W500 => _s(14, FontWeight.w500);
  static TextStyle get font14W400 => _s(14, FontWeight.w400);
  static TextStyle get font13_5W700 => _s(13.5, FontWeight.w700);
  static TextStyle get font13_5W600 => _s(13.5, FontWeight.w600);
  static TextStyle get font13_5W400 => _s(13.5, FontWeight.w400);
  static TextStyle get font13W700 => _s(13, FontWeight.w700);
  static TextStyle get font13W600 => _s(13, FontWeight.w600);
  static TextStyle get font13W400 => _s(13, FontWeight.w400);
  static TextStyle get font12_5W600 => _s(12.5, FontWeight.w600);
  static TextStyle get font12_5W400 => _s(12.5, FontWeight.w400);
  static TextStyle get font12W600 => _s(12, FontWeight.w600);
  static TextStyle get font12W500 => _s(12, FontWeight.w500);
  static TextStyle get font12W400 => _s(12, FontWeight.w400);
  static TextStyle get font11_5W600 => _s(11.5, FontWeight.w600);
  static TextStyle get font11_5W400 => _s(11.5, FontWeight.w400);
  static TextStyle get font11W600 => _s(11, FontWeight.w600);
  static TextStyle get font11W400 => _s(11, FontWeight.w400);
  static TextStyle get font10_5W400 => _s(10.5, FontWeight.w400);
  static TextStyle get font10W400 => _s(10, FontWeight.w400);

  /// Muted 12 label used across cards (`.lbl`).
  static TextStyle get label => font12W400.copyWith(color: AppColor.muted);
}

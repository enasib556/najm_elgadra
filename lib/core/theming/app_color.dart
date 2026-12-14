import 'package:flutter/material.dart';

/// Palette from Figma "HR" + prototype CSS variables.
///
/// Surface / text tokens are getters that follow [dark]; brand and accent
/// colours stay constant. [dark] is set by `SettingsCubit` before rebuilding.
abstract final class AppColor {
  static bool dark = false;

  /// Navy used as text / icon / outline colour (light periwinkle in dark).
  static Color get navyText => dark ? const Color(0xFFC9D3F0) : const Color(0xFF14213D);

  static const Color navy = Color(0xFF14213D);
  static const Color navy2 = Color(0xFF1F2E55);
  static const Color navy3 = Color(0xFF2A3B68);
  static const Color navy4 = Color(0xFF3B4F8A);
  static const Color navy5 = Color(0xFF22336A);
  static const Color red = Color(0xFFDF3156);
  static const Color red2 = Color(0xFFC4204A);
  static const Color redDeep = Color(0xFFA8173B);
  static Color get redPale => dark ? const Color(0xFF3A1726) : const Color(0xFFFDE8ED);
  static Color get redBorder => dark ? const Color(0xFF6B2A3E) : const Color(0xFFF4B4C3);
  static Color get background => dark ? const Color(0xFF0B1020) : const Color(0xFFF3F4F8);
  static Color get card => dark ? const Color(0xFF161D33) : const Color(0xFFFFFFFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static Color get ink => dark ? const Color(0xFFECEFF7) : const Color(0xFF141A2E);
  static Color get ink2 => dark ? const Color(0xFFC5CBDB) : const Color(0xFF3A4258);
  static Color get muted => dark ? const Color(0xFF9AA3BC) : const Color(0xFF6F7790);
  static const Color iconMuted = Color(0xFF8A92A8);
  static Color get hint => dark ? const Color(0xFF6E7794) : const Color(0xFF9AA1B5);
  static Color get line => dark ? const Color(0xFF263052) : const Color(0xFFE5E8EF);
  static Color get lineStrong => dark ? const Color(0xFF34406A) : const Color(0xFFC9CEDE);
  static Color get checkboxLine => dark ? const Color(0xFF3A466E) : const Color(0xFFCDD2DE);
  static Color get stepLine => dark ? const Color(0xFF2A3558) : const Color(0xFFDFE2EA);
  static Color get stepBorder => dark ? const Color(0xFF34406A) : const Color(0xFFD4D8E3);
  static Color get progressTrack => dark ? const Color(0xFF2A3558) : const Color(0xFFDDE1EA);
  static Color get segmentTrack => dark ? const Color(0xFF1E2742) : const Color(0xFFE6E9F1);
  static Color get toggleOff => dark ? const Color(0xFF3A466E) : const Color(0xFFD5D9E3);
  static Color get grab => dark ? const Color(0xFF3A466E) : const Color(0xFFD8DCE6);
  static Color get goArrow => dark ? const Color(0xFF5A6488) : const Color(0xFFB4BACB);
  static const Color green = Color(0xFF14A05A);
  static Color get greenPale => dark ? const Color(0xFF12321F) : const Color(0xFFE3F6EC);
  static Color get greenDark => dark ? const Color(0xFF6EE7A8) : const Color(0xFF0D6B3C);
  static const Color mint = Color(0xFF6EE7A8);
  static const Color amber = Color(0xFFC97A09);
  static Color get amberPale => dark ? const Color(0xFF33290F) : const Color(0xFFFFF4D9);
  static Color get amberBorder => dark ? const Color(0xFF5E4A12) : const Color(0xFFF0D58A);
  static Color get amberText => dark ? const Color(0xFFF0C766) : const Color(0xFF7A5A00);
  static Color get amberTextDark => dark ? const Color(0xFFF5D27A) : const Color(0xFF5C4300);
  static const Color gold = Color(0xFFB8860B);
  static const Color blue = Color(0xFF2F6BFF);
  static Color get bluePale => dark ? const Color(0xFF18264A) : const Color(0xFFE8EFFF);
  static const Color blueSoft = Color(0xFF7AA2FF);
  static const Color purple = Color(0xFF6D4AE0);
  static Color get purplePale => dark ? const Color(0xFF261E48) : const Color(0xFFEFEAFD);
  static Color get greyPale => dark ? const Color(0xFF222B47) : const Color(0xFFECEEF3);
  static const Color yellow = Color(0xFFFFD56B);
  static const Color nightDot = Color(0xFF7A8BC4);
  static const Color onNavyMuted = Color(0xFFAEB8D4);
  static const Color onNavyLabel = Color(0xFF9FB0D6);
  static const Color onNavySoft = Color(0xFFC2CDE6);
  static const Color onNavyChip = Color(0xFFD8E0F2);
  static const Color onNavyKpi = Color(0xFFA9B6D8);
  static const Color onNavyInfo = Color(0xFFAAB6D6);
  static const Color onNavyToday = Color(0xFFB9C4E0);
  static Color get mapBg => dark ? const Color(0xFF1A2138) : const Color(0xFFE8ECF2);
  static Color get mapBlock => dark ? const Color(0xFF232B45) : const Color(0xFFDDE3EB);
  static Color get mapPark => dark ? const Color(0xFF173826) : const Color(0xFFD3ECDB);
  static const Color mapLane = Color(0xFFF3D27A);
  static const Color scrim = Color(0x730A0F1E);
  static const Color white07 = Color(0x12FFFFFF);
  static const Color white10 = Color(0x1AFFFFFF);
  static const Color white12 = Color(0x1FFFFFFF);
  static const Color white45 = Color(0x73FFFFFF);

  /// Frosted bar surface (92% opacity), dark-aware.
  static Color get navBar => dark ? const Color(0xEB161D33) : const Color(0xEBFFFFFF);
  static const Color black45 = Color(0x73000000);

  // Camera mock illustration (manual attendance photo proof)
  static const Color camBg = Color(0xFF0E1322);
  static const Color camSky1 = Color(0xFF7DA2C9);
  static const Color camSky2 = Color(0xFFB9CDE0);
  static const Color camGround1 = Color(0xFF8C7C66);
  static const Color camGround2 = Color(0xFF6B5D4C);
  static const Color camCrane = Color(0xFFE0A526);
  static const Color camBld1 = Color(0xFF9AA4B2);
  static const Color camBld2 = Color(0xFF7F8A99);
  static const Color camSkin = Color(0xFFC58C62);
  static const Color camHelmet = Color(0xFFF5C518);
  static const Color camVest = Color(0xFFFF7A1A);
  static const Color camStripe = Color(0xFFE9EEF3);
  static const Color white70 = Color(0xB3FFFFFF);

  // Punch button gradients / glow
  static const Color punchRedLight = Color(0xFFEF4A6E);
  static const Color punchRedDark = Color(0xFFC71F48);
  static const Color punchNavyLight = Color(0xFF2F4277);
  static const Color shadow20 = Color(0x33000000);
}

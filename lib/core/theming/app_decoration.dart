import 'package:flutter/material.dart';

import 'package:hr/core/theming/app_color.dart';

abstract final class AppShadow {
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0D141A2E), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x0F141A2E), offset: Offset(0, 6), blurRadius: 20),
  ];
  static const List<BoxShadow> sheet = [BoxShadow(color: Color(0x1A141A2E), offset: Offset(0, -10), blurRadius: 30)];
  static const List<BoxShadow> segment = [BoxShadow(color: Color(0x1A141A2E), offset: Offset(0, 2), blurRadius: 6)];
  static const List<BoxShadow> toast = [BoxShadow(color: Color(0x40000000), offset: Offset(0, 10), blurRadius: 30)];
  static const List<BoxShadow> redGlow = [BoxShadow(color: Color(0x66DF3156), offset: Offset(0, 10), blurRadius: 24)];
  static const List<BoxShadow> redGlowSmall = [
    BoxShadow(color: Color(0x59DF3156), offset: Offset(0, 8), blurRadius: 18),
  ];
}

abstract final class AppGradient {
  static const LinearGradient navyCard = LinearGradient(
    begin: Alignment(-0.5, -0.87),
    end: Alignment(0.5, 0.87),
    colors: [AppColor.navy2, AppColor.navy],
    stops: [0, 0.7],
  );
  static const LinearGradient avatar = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColor.navy3, AppColor.navy],
  );
  static const LinearGradient avatarRed = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColor.red, AppColor.redDeep],
  );
  static const LinearGradient avatarRental = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColor.navy4, AppColor.navy5],
  );
  static const LinearGradient navyBar = LinearGradient(colors: [AppColor.navy3, AppColor.navy]);
  static const LinearGradient navyBarAlt = LinearGradient(colors: [AppColor.navy4, AppColor.navy5]);
  static const RadialGradient redGlowSpot = RadialGradient(
    colors: [Color(0x59DF3156), Color(0x00DF3156)],
    stops: [0, 0.7],
  );
}

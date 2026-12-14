import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/nav/nav_item.dart';
import 'package:hr/nav/nav_tab.dart';

/// `.nav`: frosted bar (card colour), top hairline, items spaced around.
class AppBottomNav extends StatelessWidget {
  final List<NavTab> tabs;
  final NavTab current;
  final int badge;
  final ValueChanged<NavTab> onTap;

  const AppBottomNav({super.key, required this.tabs, required this.current, required this.badge, required this.onTap});

  (String, String) _meta(BuildContext context, NavTab t) {
    final l = context.l10n;
    return switch (t) {
      NavTab.home => (AssetsManager.home, l.navHome),
      NavTab.record => (AssetsManager.calendar, l.navRecord),
      NavTab.punch => (AssetsManager.clock, l.navPunch),
      NavTab.requests => (AssetsManager.doc, l.navRequests),
      NavTab.profile => (AssetsManager.user, l.navProfile),
      NavTab.team => (AssetsManager.team, l.navTeam),
    };
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: EdgeInsets.only(top: 10.h, bottom: MediaQuery.paddingOf(context).bottom + 10.h),
          decoration: BoxDecoration(
            color: AppColor.navBar,
            border: Border(top: BorderSide(color: AppColor.line)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (final t in tabs)
                NavItem(
                  icon: _meta(context, t).$1,
                  label: _meta(context, t).$2,
                  active: t == current,
                  badge: t == NavTab.requests ? badge : 0,
                  onTap: () => onTap(t),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// One nav button: active = navy, icon lifts 2 px, red bar on top.
class NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool active;
  final int badge;
  final VoidCallback onTap;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
    this.badge = 0,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColor.navyText : AppColor.iconMuted;
    return Semantics(
      selected: active,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 64.w,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                top: -10.h,
                child: AnimatedOpacity(
                  opacity: active ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    width: 26.w,
                    height: 3.h,
                    decoration: BoxDecoration(color: AppColor.red, borderRadius: BorderRadius.circular(3.r)),
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSlide(
                    offset: Offset(0, active ? -0.08 : 0),
                    duration: const Duration(milliseconds: 300),
                    curve: const Cubic(0.2, 0.8, 0.2, 1),
                    child: AppIcon(icon, size: 24, color: color),
                  ),
                  SizedBox(height: 4.h),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: AppTextStyle.font11W600.copyWith(color: color),
                    child: Text(label),
                  ),
                ],
              ),
              if (badge > 0) PositionedDirectional(top: -4.h, end: 14.w, child: _Badge(badge)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final int count;

  const _Badge(this.count);

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 17.r),
      height: 17.r,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColor.red, borderRadius: BorderRadius.circular(9.r)),
      child: Text('$count', style: AppTextStyle.font10W400.copyWith(color: AppColor.white)),
    );
  }
}

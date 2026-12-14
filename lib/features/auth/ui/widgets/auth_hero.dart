import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// Navy hero with a faint big star, a badge, title and subtitle.
class AuthHero extends StatelessWidget {
  final double height;
  final Widget badge;
  final String title;
  final String subtitle;
  final Widget? topAction;

  const AuthHero({
    super.key,
    required this.height,
    required this.badge,
    required this.title,
    required this.subtitle,
    this.topAction,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height.h,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          PositionedDirectional(
            end: -60.w,
            top: 20.h,
            child: Opacity(opacity: 0.07, child: AppIcon(AssetsManager.starFill, size: 300, color: AppColor.white)),
          ),
          if (topAction != null)
            PositionedDirectional(top: MediaQuery.paddingOf(context).top + 6.h, start: 22.w, child: topAction!),
          PositionedDirectional(
            start: 26.w,
            end: 26.w,
            bottom: 32.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                badge,
                SizedBox(height: 12.h),
                Text(title, style: AppTextStyle.font28W700.copyWith(color: AppColor.white, height: 1.35)),
                SizedBox(height: 4.h),
                Text(subtitle, style: AppTextStyle.font14W400.copyWith(color: AppColor.onNavyMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

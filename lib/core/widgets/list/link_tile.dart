import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';

/// `.link` / `.act`: tinted icon box, title, subtitle, chevron.
class LinkTile extends StatelessWidget {
  final String icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final double iconBox;

  const LinkTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.iconBox = 42,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: AppPressable(
        onTap: onTap,
        scale: 0.98,
        child: AppCard(
          padding: EdgeInsets.all(14.r),
          child: Row(
            children: [
              Container(
                width: iconBox.r,
                height: iconBox.r,
                decoration: BoxDecoration(color: iconBackground, borderRadius: BorderRadius.circular(13.r)),
                child: Center(child: AppIcon(icon, size: 22, color: iconColor)),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyle.font15W700),
                    Text(subtitle, style: AppTextStyle.label),
                  ],
                ),
              ),
              AppIcon(AssetsManager.forward, size: 18, color: AppColor.goArrow),
            ],
          ),
        ),
      ),
    );
  }
}

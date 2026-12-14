import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';

/// `.tile`: tinted icon square, bold title, muted subtitle; press scale .97.
class ServiceTile extends StatelessWidget {
  final String icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ServiceTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppPressable(
      onTap: onTap,
      child: AppCard(
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(color: iconBackground, borderRadius: BorderRadius.circular(12.r)),
              child: Center(child: AppIcon(icon, color: iconColor)),
            ),
            SizedBox(height: 10.h),
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyle.font14W700),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.label.copyWith(fontSize: 11.5.sp),
            ),
          ],
        ),
      ),
    );
  }
}

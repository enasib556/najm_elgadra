import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';

/// `.pcard`: navy card "my punch" with red (or white when punched in) button.
class PunchCard extends StatelessWidget {
  final String caption;
  final String shift;
  final String sites;
  final String buttonLabel;
  final bool punchedIn;
  final VoidCallback onPunch;

  const PunchCard({
    super.key,
    required this.caption,
    required this.shift,
    required this.sites,
    required this.buttonLabel,
    required this.punchedIn,
    required this.onPunch,
  });

  @override
  Widget build(BuildContext context) {
    final fg = punchedIn ? AppColor.navy : AppColor.white;
    return Container(
      margin: EdgeInsets.only(bottom: 4.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(gradient: AppGradient.navyCard, borderRadius: BorderRadius.circular(20.r)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(caption, style: AppTextStyle.font11_5W400.copyWith(color: AppColor.onNavyLabel)),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  child: Text(shift, style: AppTextStyle.font17W700.copyWith(color: AppColor.white)),
                ),
                Text(sites, style: AppTextStyle.font11_5W400.copyWith(color: AppColor.onNavyLabel)),
              ],
            ),
          ),
          AppPressable(
            onTap: onPunch,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
              decoration: BoxDecoration(
                color: punchedIn ? AppColor.white : AppColor.red,
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: punchedIn ? null : AppShadow.redGlowSmall,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(AssetsManager.fingerprint, size: 18, color: fg),
                  SizedBox(width: 6.w),
                  Text(buttonLabel, style: AppTextStyle.font13_5W700.copyWith(color: fg)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

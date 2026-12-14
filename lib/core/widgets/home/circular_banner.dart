import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// `.circ`: amber circular (تعميم) banner, single line ellipsis.
class CircularBanner extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CircularBanner({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Material(
        color: AppColor.amberPale,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
          side: BorderSide(color: AppColor.amberBorder, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 11.h),
            child: Row(
              children: [
                const AppIcon(AssetsManager.megaphone, color: AppColor.amber),
                SizedBox(width: 10.w),
                Text(
                  context.l10n.circularPrefix,
                  style: AppTextStyle.font13W700.copyWith(color: AppColor.amberTextDark),
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.font13W400.copyWith(color: AppColor.amberText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

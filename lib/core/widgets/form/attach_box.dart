import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/form/dashed_border.dart';

/// Dashed "attach a file" box. [highlight] turns the border red (required).
class AttachBox extends StatelessWidget {
  final String label;
  final bool highlight;
  final VoidCallback? onTap;

  const AttachBox({super.key, required this.label, this.highlight = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: DashedBorder(
        color: highlight ? AppColor.red : AppColor.lineStrong,
        radius: 14.r,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: SizedBox(
            height: 50.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(AssetsManager.attach, size: 18, color: AppColor.muted),
                SizedBox(width: 8.w),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.font13_5W400.copyWith(color: AppColor.ink2),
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

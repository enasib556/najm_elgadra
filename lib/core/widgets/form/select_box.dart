import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// `.sel`: 50-high picker row with trailing icon (chevron by default).
class SelectBox extends StatelessWidget {
  final String text;
  final String? icon;
  final bool placeholder;
  final VoidCallback? onTap;
  final double fontSize;

  const SelectBox({
    super.key,
    required this.text,
    this.icon = AssetsManager.chevronDown,
    this.placeholder = false,
    this.onTap,
    this.fontSize = 14.5,
  });

  @override
  Widget build(BuildContext context) {
    final style = placeholder
        ? AppTextStyle.font14_5W600.copyWith(color: AppColor.hint, fontWeight: FontWeight.w400)
        : AppTextStyle.font14_5W600;
    return Material(
      color: AppColor.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: BorderSide(color: AppColor.line, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          height: 50.h,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.copyWith(fontSize: fontSize.sp),
                ),
              ),
              if (icon != null)
                AppIcon(icon!, size: icon == AssetsManager.chevronDown ? 16 : 17, color: AppColor.navyText),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.sec-t`: bold title with optional red link at the end.
class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry? padding;

  const SectionTitle(this.title, {super.key, this.action, this.onAction, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.fromLTRB(2.w, 20.h, 2.w, 10.h),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyle.font15W700)),
          if (action != null)
            InkWell(
              onTap: onAction,
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.all(4.r),
                child: Text(action!, style: AppTextStyle.font12_5W600.copyWith(color: AppColor.red)),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.fl`: labelled form block.
class FieldLabel extends StatelessWidget {
  final String? label;
  final Widget child;
  final double bottom;

  const FieldLabel({super.key, this.label, required this.child, this.bottom = 14});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottom.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (label != null) ...[
            Text(label!, style: AppTextStyle.font12_5W600.copyWith(color: AppColor.ink2)),
            SizedBox(height: 7.h),
          ],
          child,
        ],
      ),
    );
  }
}

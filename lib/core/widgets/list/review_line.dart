import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.ln2`: label / value line with a dashed-look divider (none when [last]).
class ReviewLine extends StatelessWidget {
  final String label;
  final String value;
  final bool last;

  const ReviewLine(this.label, this.value, {super.key, this.last = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 7.h),
      decoration: BoxDecoration(
        border: last ? null : Border(bottom: BorderSide(color: AppColor.line)),
      ),
      child: Row(
        children: [
          Text(label, style: AppTextStyle.font13_5W400.copyWith(color: AppColor.muted)),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(value, textAlign: TextAlign.end, style: AppTextStyle.font13_5W700),
          ),
        ],
      ),
    );
  }
}

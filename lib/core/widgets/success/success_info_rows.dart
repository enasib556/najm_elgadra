import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/success/success_data.dart';

/// `.succ .info`: translucent label/value rows.
class SuccessInfoRows extends StatelessWidget {
  final List<SuccessRow> rows;

  const SuccessInfoRows({super.key, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final r in rows)
          Container(
            margin: EdgeInsets.only(bottom: 8.h),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
            decoration: BoxDecoration(color: AppColor.white07, borderRadius: BorderRadius.circular(12.r)),
            child: Row(
              children: [
                Text(r.label, style: AppTextStyle.font13_5W400.copyWith(color: AppColor.onNavyInfo)),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    r.value,
                    textAlign: TextAlign.end,
                    style: AppTextStyle.font13_5W700.copyWith(color: r.valueColor ?? AppColor.white),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

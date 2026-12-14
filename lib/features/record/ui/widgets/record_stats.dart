import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/features/record/data/model/attendance_record.dart';

/// `.mon`: four month counters.
class RecordStats extends StatelessWidget {
  final RecordMonth? data;

  const RecordStats({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final d = data;
    final items = [
      (d?.present ?? 0, l.statPresent, AppColor.green),
      (d?.late ?? 0, l.statLate, AppColor.amber),
      (d?.absent ?? 0, l.statAbsent, AppColor.red),
      (d?.manual ?? 0, l.statManual, AppColor.ink),
    ];
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          for (final (i, (v, label, color)) in items.indexed) ...[
            if (i > 0) SizedBox(width: 8.w),
            Expanded(
              child: AppCard(
                radius: 16,
                padding: EdgeInsets.all(12.r),
                child: Column(
                  children: [
                    Text('$v', style: AppTextStyle.font22W700.copyWith(color: color)),
                    Text(label, style: AppTextStyle.font11W400.copyWith(color: AppColor.muted)),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

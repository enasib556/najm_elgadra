import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/record/data/model/attendance_record.dart';
import 'package:hr/features/record/ui/widgets/in_out_times.dart';

/// `.rec`: date column, in/out times, optional note and kind chip.
class RecordRow extends StatelessWidget {
  final AttendanceRecord record;
  final VoidCallback? onTap;

  const RecordRow({super.key, required this.record, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (label, tone) = switch (record.kind) {
      RecordKind.app => (l.kindApp, record.late ? ChipTone.amber : ChipTone.green),
      RecordKind.manual => (l.kindManual, ChipTone.blue),
      RecordKind.correction => (l.kindCorrection, ChipTone.navy),
      RecordKind.absent => (l.kindAbsent, ChipTone.red),
    };
    return AppPressable(
      onTap: onTap,
      scale: 0.98,
      child: AppCard(
        radius: 16,
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          children: [
            Container(
              width: 44.w,
              padding: EdgeInsetsDirectional.only(end: 10.w),
              decoration: BoxDecoration(
                border: BorderDirectional(end: BorderSide(color: AppColor.line)),
              ),
              child: Column(
                children: [
                  Text('${record.day.day}', style: AppTextStyle.font18W700.copyWith(height: 1.1)),
                  Text(Fmt.shortDay(record.day), style: AppTextStyle.font10_5W400.copyWith(color: AppColor.muted)),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InOutTimes(
                    timeIn: record.checkIn == null ? '—' : Fmt.time(record.checkIn),
                    timeOut: record.checkOut == null ? '—' : Fmt.time(record.checkOut),
                  ),
                  if (record.late || record.project != null)
                    Padding(
                      padding: EdgeInsets.only(top: 3.h),
                      child: Text(
                        [if (record.late) l.lateStatus(Fmt.minutes(record.lateMinutes)), ?record.project].join(' • '),
                        style: AppTextStyle.label,
                      ),
                    ),
                ],
              ),
            ),
            StatusChip(label, tone: tone),
          ],
        ),
      ),
    );
  }
}

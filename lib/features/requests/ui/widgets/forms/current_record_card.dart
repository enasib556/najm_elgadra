import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/record/data/model/attendance_record.dart';
import 'package:hr/features/record/ui/widgets/in_out_times.dart';

/// The attendance record of the day being corrected (from `me/attendance`).
class CurrentRecordCard extends StatelessWidget {
  final DateTime day;
  final AttendanceRecord? record;
  final bool loading;

  const CurrentRecordCard({super.key, required this.day, required this.record, this.loading = false});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final r = record;
    final missingOut = r != null && r.checkIn != null && r.checkOut == null;
    return AppCard(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.currentRecord(Fmt.dayDate(day)), style: AppTextStyle.font13_5W700)),
              if (missingOut) StatusChip(l.missingOut, tone: ChipTone.red),
              if (r == null && !loading) StatusChip(l.kindAbsent, tone: ChipTone.neutral),
            ],
          ),
          SizedBox(height: 8.h),
          if (r == null)
            Text(loading ? '…' : l.noRecordDay, style: AppTextStyle.label)
          else ...[
            InOutTimes(
              timeIn: r.checkIn == null ? '—' : Fmt.time(r.checkIn),
              timeOut: r.checkOut == null ? '—' : Fmt.time(r.checkOut),
              outColor: missingOut ? AppColor.red : null,
            ),
            if (r.project != null) ...[SizedBox(height: 3.h), Text(r.project!, style: AppTextStyle.label)],
          ],
        ],
      ),
    );
  }
}

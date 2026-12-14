import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';

/// From / to pickers and the blue duration strip.
class LeaveDates extends StatelessWidget {
  final DateTime from;
  final DateTime to;
  final void Function(DateTime from, DateTime to) onChanged;

  const LeaveDates({super.key, required this.from, required this.to, required this.onChanged});

  int get days => to.difference(from).inDays + 1;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    final first = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 30));
    final last = now.add(const Duration(days: 365));
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: FieldLabel(
                label: l.fromLabel,
                bottom: 10,
                child: DateBox(
                  value: from,
                  first: first,
                  last: last,
                  fontSize: 13.5,
                  onChanged: (d) => onChanged(d, to.isBefore(d) ? d : to),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: FieldLabel(
                label: l.toLabel,
                bottom: 10,
                child: DateBox(
                  value: to,
                  first: from,
                  last: last,
                  fontSize: 13.5,
                  onChanged: (d) => onChanged(from, d),
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
          decoration: BoxDecoration(color: AppColor.bluePale, borderRadius: BorderRadius.circular(12.r)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l.durationDays(days), style: AppTextStyle.font13W700.copyWith(color: AppColor.blue)),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  l.expectedReturn(Fmt.dayDate(to.add(const Duration(days: 1)))),
                  textAlign: TextAlign.end,
                  style: AppTextStyle.font13W400.copyWith(color: AppColor.blue),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

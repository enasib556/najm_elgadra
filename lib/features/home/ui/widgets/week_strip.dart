import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/features/schedule/data/model/schedule_day.dart';

/// `.week`: seven day cells; today is navy. Today's dot hides after punch-in.
class WeekStrip extends StatelessWidget {
  final List<ScheduleDay> days;
  final bool punchedIn;

  const WeekStrip({super.key, required this.days, required this.punchedIn});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (i, d) in days.indexed) ...[
          if (i > 0) SizedBox(width: 6.w),
          Expanded(
            child: _DayCell(day: d, hideDot: d.today && punchedIn),
          ),
        ],
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  final ScheduleDay day;
  final bool hideDot;

  const _DayCell({required this.day, required this.hideDot});

  @override
  Widget build(BuildContext context) {
    final t = day.today;
    return Container(
      padding: EdgeInsets.only(top: 9.h, bottom: 8.h),
      decoration: BoxDecoration(
        color: t ? AppColor.navy : AppColor.card,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: AppShadow.card,
      ),
      child: Column(
        children: [
          Text(
            Fmt.shortDay(day.day),
            style: AppTextStyle.font11W400.copyWith(color: t ? AppColor.onNavyToday : AppColor.muted),
          ),
          Padding(
            padding: EdgeInsets.only(top: 2.h, bottom: 4.h),
            child: Text(
              '${day.day?.day ?? ''}',
              style: AppTextStyle.font12_5W600.copyWith(
                fontWeight: FontWeight.w700,
                color: t ? AppColor.white : AppColor.ink,
              ),
            ),
          ),
          AnimatedOpacity(opacity: hideDot ? 0 : 1, duration: const Duration(milliseconds: 300), child: _dot()),
        ],
      ),
    );
  }

  Widget _dot() {
    final st = day.status;
    final color = switch (st) {
      'present' => AppColor.green,
      'late' => AppColor.amber,
      'absent' => AppColor.red,
      'leave' => AppColor.blue,
      _ => day.today && !day.off ? AppColor.nightDot : Colors.transparent,
    };
    final outline = color == Colors.transparent;
    return Opacity(
      opacity: day.off ? 0.4 : 1,
      child: Container(
        width: 6.r,
        height: 6.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: outline ? Border.all(color: AppColor.lineStrong, width: 1.5) : null,
        ),
      ),
    );
  }
}

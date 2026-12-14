import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/features/home/data/model/home_model.dart';

/// `.clock`: now + grace left (or late by), worked time + expected out,
/// or the finished shift.
class PunchClockLine extends StatelessWidget {
  final HomeModel home;

  const PunchClockLine({super.key, required this.home});

  /// Minutes from now to shift start + grace (negative = late).
  int? _graceLeft() {
    final sh = home.shift, open = home.shift?.windowOpensAt;
    if (sh == null || open == null || !sh.start.contains(':')) return null;
    final p = sh.start.split(':');
    var start = DateTime(open.year, open.month, open.day, int.parse(p[0]), int.parse(p[1]));
    if (start.isBefore(open)) start = start.add(const Duration(days: 1));
    return start.add(Duration(minutes: sh.graceMinutes)).difference(DateTime.now()).inMinutes;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final base = AppTextStyle.font13W400.copyWith(color: AppColor.muted);
    final bold = AppTextStyle.font13W700;
    final p = home.punch;
    final left = _graceLeft();
    final spans = p.done
        ? [TextSpan(text: l.shiftDoneToday(Fmt.minutes(p.workedMinutes)))]
        : p.checkedIn
        ? [
            TextSpan(text: l.workedLabel),
            TextSpan(text: Fmt.clock(p.checkInAt ?? DateTime.now()), style: bold),
            TextSpan(text: l.expectedOutLabel),
            TextSpan(text: Fmt.hhmm(home.shift?.end), style: bold),
          ]
        : [
            TextSpan(text: l.nowLabel),
            TextSpan(text: Fmt.time(DateTime.now()), style: bold),
            if (left != null) ...[
              TextSpan(text: left >= 0 ? l.graceLeftLabel : l.lateByLabel),
              TextSpan(
                text: Fmt.minutes(left.abs()),
                style: bold.copyWith(color: left >= 0 ? AppColor.green : AppColor.red),
              ),
            ],
          ];
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Text.rich(
        TextSpan(style: base, children: spans),
        textAlign: TextAlign.center,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/helpers/formatters.dart';

/// `.rule` cards + the on-time / late / manual colour band.
class PunchRules extends StatelessWidget {
  final double? start;
  final int grace;
  final int windowHours;

  const PunchRules({super.key, required this.start, required this.grace, required this.windowHours});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s0 = start ?? 8, g = s0 + grace / 60, w = s0 + windowHours;
    final t = ['${Fmt.hour(s0)}–${Fmt.hour(g)}', '${Fmt.hour(g)}–${Fmt.hour(w)}', Fmt.hour(w)];
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _Rule(l.lateGrace, Fmt.minutes(grace), l.noDeduction)),
            SizedBox(width: 10.w),
            Expanded(child: _Rule(l.punchWindow, Fmt.minutes(windowHours * 60), l.appClosesAfter)),
          ],
        ),
        AppCard(
          margin: EdgeInsets.only(top: 10.h),
          padding: EdgeInsets.all(12.r),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Band(grace.clamp(1, 600), '${t[0]}\n${l.bandOnTime}', AppColor.greenPale, AppColor.green),
                  _Band(
                    (windowHours * 60 - grace).clamp(1, 1440),
                    '${t[1]}\n${l.bandLate}',
                    AppColor.amberPale,
                    AppColor.amber,
                  ),
                  _Band(
                    ((windowHours * 60) ~/ 3).clamp(1, 600),
                    '${l.bandAfter(t[2])}\n${l.bandManual}',
                    AppColor.redPale,
                    AppColor.red,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Rule extends StatelessWidget {
  final String label, value, sub;

  const _Rule(this.label, this.value, this.sub);

  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.all(12.r),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyle.label),
        Text(value, style: AppTextStyle.font20W700),
        Text(sub, style: AppTextStyle.label),
      ],
    ),
  );
}

class _Band extends StatelessWidget {
  final int flex;
  final String text;
  final Color bg, fg;

  const _Band(this.flex, this.text, this.bg, this.fg);

  @override
  Widget build(BuildContext context) => Expanded(
    flex: flex,
    child: Container(
      color: bg,
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 2.w),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyle.font11W600.copyWith(color: fg),
      ),
    ),
  );
}

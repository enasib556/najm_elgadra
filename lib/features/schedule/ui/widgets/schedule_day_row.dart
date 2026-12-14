import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/features/schedule/data/model/schedule_day.dart';

/// `.sd`: day name + shift bar placed on the hour axis; bar grows in.
class ScheduleDayRow extends StatelessWidget {
  final ScheduleDay day;
  final (double, double) axis;

  const ScheduleDayRow({super.key, required this.day, required this.axis});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      radius: 16,
      ringColor: day.today ? AppColor.red : null,
      child: Row(
        children: [
          SizedBox(
            width: 54.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(day.name, style: AppTextStyle.font14W700),
                Text(day.date, style: AppTextStyle.font11W400.copyWith(color: AppColor.muted)),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _Bar(day: day, axis: axis),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final ScheduleDay day;
  final (double, double) axis;

  const _Bar({required this.day, required this.axis});

  @override
  Widget build(BuildContext context) {
    final s = axis.$1, span = (axis.$2 - s).clamp(1, 48);
    return Container(
      height: 30.h,
      decoration: BoxDecoration(color: AppColor.background, borderRadius: BorderRadius.circular(9.r)),
      child: day.off
          ? Center(child: Text(context.l10n.restDay, style: AppTextStyle.label))
          : LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                return Stack(
                  children: [
                    PositionedDirectional(
                      start: (day.start! - s) / span * w,
                      top: 0,
                      bottom: 0,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: (day.end! - day.start!) / span * w),
                        duration: const Duration(milliseconds: 700),
                        curve: const Cubic(0.2, 0.8, 0.2, 1),
                        builder: (_, width, _) => Container(
                          width: width,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            gradient: day.alt ? AppGradient.navyBarAlt : AppGradient.navyBar,
                            borderRadius: BorderRadius.circular(9.r),
                          ),
                          child: Text(
                            day.label!,
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: AppTextStyle.font11W600.copyWith(color: AppColor.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/features/schedule/data/model/schedule_day.dart';

/// Schedule name card + hour axis above the day rows.
class ScheduleHeader extends StatelessWidget {
  final ScheduleWeek week;

  const ScheduleHeader({super.key, required this.week});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppCard(
          margin: EdgeInsets.only(bottom: 12.h),
          child: Row(
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(color: AppColor.navy, borderRadius: BorderRadius.circular(14.r)),
                child: const Center(child: AppIcon(AssetsManager.moon, size: 22, color: AppColor.yellow)),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(week.shiftName, style: AppTextStyle.font15W700),
                    if (week.days.isNotEmpty)
                      Text('${week.days.first.date} – ${week.days.last.date}', style: AppTextStyle.label),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(80.w, 0, 14.w, 4.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final t in week.ticks) Text(t, style: AppTextStyle.font10W400.copyWith(color: AppColor.muted)),
            ],
          ),
        ),
      ],
    );
  }
}

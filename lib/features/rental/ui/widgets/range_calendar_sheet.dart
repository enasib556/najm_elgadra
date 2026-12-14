import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/features/rental/logic/rental_cubit/rental_cubit.dart';
import 'package:hr/features/rental/ui/widgets/calendar_day_cell.dart';
import 'package:hr/features/rental/ui/widgets/rental_dates.dart';

/// M38: month grid; tap start then end day. Needs [RentalCubit] above it.
class RangeCalendarSheet extends StatelessWidget {
  const RangeCalendarSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return BlocBuilder<RentalCubit, RentalState>(
      builder: (context, s) {
        final cubit = context.read<RentalCubit>();
        // Grid starts on Saturday; offset of day 1.
        final offset = s.month.weekday % 7 + 1;
        final hint = s.picking
            ? l.calHintEnd
            : (!s.touched
                  ? l.calHintStart
                  : l.calHintRange(
                      rentalDayLabel(context, s.day(s.start)),
                      rentalDayLabel(context, s.day(s.end)),
                      s.days,
                    ));
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Text(rentalMonthLabel(context, s.month), style: AppTextStyle.font16W700),
            ),
            AppCard(
              padding: EdgeInsets.all(10.r),
              child: GridView.count(
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.05,
                children: [
                  for (final w in l.calWeekdays.split(','))
                    Center(
                      child: Text(w, style: AppTextStyle.font12W600.copyWith(color: AppColor.muted)),
                    ),
                  for (var i = 0; i < offset % 7; i++) const SizedBox.shrink(),
                  for (var d = 1; d <= DateUtils.getDaysInMonth(s.month.year, s.month.month); d++)
                    CalendarDayCell(
                      day: d,
                      inRange: !s.picking && d >= s.start && d <= s.end,
                      isStart: d == s.start,
                      isEnd: !s.picking && d == s.end,
                      onTap: () => cubit.tapDay(d),
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Text(hint, textAlign: TextAlign.center, style: AppTextStyle.label),
            ),
            CustomButton(
              label: l.confirmPeriod,
              onPressed: () {
                cubit.confirm();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

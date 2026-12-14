import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/features/rental/logic/rental_cubit/rental_state.dart';
import 'package:hr/features/rental/ui/widgets/rental_dates.dart';

/// From / to pickers and the blue "period: N days — change" strip.
class RentalPeriodBar extends StatelessWidget {
  final RentalState state;
  final VoidCallback onChange;

  const RentalPeriodBar({super.key, required this.state, required this.onChange});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget date(String label, int d) => Expanded(
      child: FieldLabel(
        label: label,
        bottom: 10,
        child: SelectBox(
          text: rentalDayLabel(context, state.day(d)),
          icon: AssetsManager.calendar,
          fontSize: 13.5,
          onTap: onChange,
        ),
      ),
    );
    return Column(
      children: [
        Row(
          children: [
            date(l.fromLabel, state.start),
            SizedBox(width: 10.w),
            date(l.toLabel, state.end),
          ],
        ),
        Container(
          margin: EdgeInsets.only(bottom: 8.h),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
          decoration: BoxDecoration(color: AppColor.bluePale, borderRadius: BorderRadius.circular(12.r)),
          child: Row(
            children: [
              Expanded(
                child: Text(l.periodDays(state.days), style: AppTextStyle.font13W700.copyWith(color: AppColor.blue)),
              ),
              GestureDetector(
                onTap: onChange,
                child: Text(l.changePeriod, style: AppTextStyle.font12_5W600.copyWith(color: AppColor.red)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

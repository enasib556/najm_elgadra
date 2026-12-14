import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/features/home/data/model/home_model.dart';

/// `.shiftc`: navy gradient card with red glow, moon, time and meta chips.
class ShiftCard extends StatelessWidget {
  final HomeShift? shift;
  final DateTime? today;
  final String? project;

  const ShiftCard({super.key, required this.shift, this.today, this.project});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(gradient: AppGradient.navyCard),
        child: Stack(
          children: [
            PositionedDirectional(
              end: -80.w,
              top: -90.h,
              child: Container(
                width: 220.r,
                height: 220.r,
                decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppGradient.redGlowSpot),
              ),
            ),
            PositionedDirectional(
              end: 18.w,
              top: 16.h,
              child: const AppIcon(AssetsManager.moon, size: 26, color: AppColor.yellow),
            ),
            Padding(
              padding: EdgeInsets.all(18.r),
              child: _ShiftContent(shift: shift, today: today, project: project),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShiftContent extends StatelessWidget {
  final HomeShift? shift;
  final DateTime? today;
  final String? project;

  const _ShiftContent({required this.shift, this.today, this.project});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sh = shift;
    final next = today?.add(const Duration(days: 1));
    final window = sh?.windowOpensAt != null && sh?.windowClosesAt != null
        ? Fmt.minutes(sh!.windowClosesAt!.difference(sh.windowOpensAt!).inMinutes)
        : null;
    final meta = [
      ?project,
      if (sh != null) l.graceChip(Fmt.minutes(sh.graceMinutes)),
      if (window != null) l.windowChip(window),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.shiftOfDay(Fmt.dayDate(today)), style: AppTextStyle.label.copyWith(color: AppColor.onNavyLabel)),
        Padding(
          padding: EdgeInsets.only(top: 4.h, bottom: 2.h),
          child: Text(
            sh == null ? l.noShiftToday : '${Fmt.hhmm(sh.start)} ← ${Fmt.hhmm(sh.end)}',
            style: AppTextStyle.font30W700.copyWith(color: AppColor.white, letterSpacing: 0.3),
          ),
        ),
        Text(
          sh == null ? '' : (sh.crossesMidnight ? '${sh.name} • ${l.shiftEndsNextDay(Fmt.weekday(next))}' : sh.name),
          style: AppTextStyle.font12_5W400.copyWith(color: AppColor.onNavySoft),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: [
            for (final m in meta)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(color: AppColor.white10, borderRadius: BorderRadius.circular(10.r)),
                child: Text(m, style: AppTextStyle.font12W400.copyWith(color: AppColor.onNavyChip)),
              ),
          ],
        ),
      ],
    );
  }
}

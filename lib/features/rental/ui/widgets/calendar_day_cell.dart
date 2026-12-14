import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// One day in the range calendar. Start/end are navy circles; the range is a
/// pale-blue band (half band on the edges toward the range).
class CalendarDayCell extends StatelessWidget {
  final int day;
  final bool inRange;
  final bool isStart;
  final bool isEnd;
  final VoidCallback onTap;

  const CalendarDayCell({
    super.key,
    required this.day,
    required this.inRange,
    required this.isStart,
    required this.isEnd,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final edge = isStart || isEnd;
    Widget band = const SizedBox.shrink();
    if (inRange && !edge) band = ColoredBox(color: AppColor.bluePale);
    if (isStart != isEnd) {
      band = FractionallySizedBox(
        widthFactor: .5,
        alignment: isStart ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
        child: ColoredBox(color: AppColor.bluePale),
      );
    }
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 42.h,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(child: band),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 38.r,
              height: 38.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: edge ? AppColor.navy : null, shape: BoxShape.circle),
              child: Text(
                '$day',
                style: (edge ? AppTextStyle.font14W700 : AppTextStyle.font14W500).copyWith(
                  color: edge ? AppColor.white : (inRange ? AppColor.blue : AppColor.ink),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

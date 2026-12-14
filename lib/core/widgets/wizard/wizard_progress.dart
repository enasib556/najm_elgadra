import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// `.prog`: one bar per step, red fill grows from the start edge (450 ms).
class WizardProgress extends StatelessWidget {
  final int total;
  final int current;

  const WizardProgress({super.key, required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) SizedBox(width: 5.w),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: Container(
                  height: 5.h,
                  color: AppColor.progressTrack,
                  alignment: AlignmentDirectional.centerStart,
                  child: AnimatedFractionallySizedBox(
                    duration: const Duration(milliseconds: 450),
                    curve: const Cubic(0.2, 0.8, 0.2, 1),
                    widthFactor: i < current ? 1 : 0,
                    heightFactor: 1,
                    child: const ColoredBox(color: AppColor.red),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/feedback/step_dot.dart';

/// `.steps`: approval path. Steps before [done] are green; step [done] pulses amber
/// when [pulseCurrent] is true.
class ApprovalSteps extends StatelessWidget {
  final List<String> labels;
  final int done;
  final bool pulseCurrent;

  const ApprovalSteps({super.key, required this.labels, required this.done, this.pulseCurrent = true});

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < labels.length; i++) {
      final state = i < done
          ? ApprovalStepState.done
          : (i == done && pulseCurrent ? ApprovalStepState.current : ApprovalStepState.idle);
      children.add(
        SizedBox(
          width: 64.w,
          child: Column(
            children: [
              StepDot(state: state, number: i + 1),
              SizedBox(height: 4.h),
              Text(
                labels[i],
                textAlign: TextAlign.center,
                style: AppTextStyle.font10_5W400.copyWith(color: AppColor.muted),
              ),
            ],
          ),
        ),
      );
      if (i < labels.length - 1) {
        children.add(
          Expanded(
            child: Container(
              height: 2,
              margin: EdgeInsets.only(bottom: 18.h),
              color: i < done ? AppColor.green : AppColor.stepLine,
            ),
          ),
        );
      }
    }
    return Padding(
      padding: EdgeInsets.only(top: 12.h),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }
}

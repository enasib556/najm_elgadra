import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

enum ApprovalStepState { done, current, idle }

/// Step circle; `current` pulses its amber halo (1.6 s, `@keyframes pulse`).
class StepDot extends StatefulWidget {
  final ApprovalStepState state;
  final int number;

  const StepDot({super.key, required this.state, required this.number});

  @override
  State<StepDot> createState() => _StepDotState();
}

class _StepDotState extends State<StepDot> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600));

  @override
  void initState() {
    super.initState();
    if (widget.state == ApprovalStepState.current) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        final t = s == ApprovalStepState.current ? (1 - (2 * _c.value - 1).abs()) : 0.0;
        return Container(
          width: 24.r,
          height: 24.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: switch (s) {
              ApprovalStepState.done => AppColor.green,
              ApprovalStepState.current => AppColor.amber,
              ApprovalStepState.idle => AppColor.background,
            },
            border: s == ApprovalStepState.idle ? Border.all(color: AppColor.stepBorder, width: 1.5) : null,
            boxShadow: s == ApprovalStepState.current
                ? [
                    BoxShadow(
                      color: Color.lerp(AppColor.amberPale, AppColor.amber.withValues(alpha: .1), t)!,
                      spreadRadius: 4 + 3 * t,
                    ),
                  ]
                : null,
          ),
          child: s == ApprovalStepState.done
              ? const AppIcon(AssetsManager.check, size: 13, color: AppColor.white)
              : Text(
                  '${widget.number}',
                  style: AppTextStyle.font11W600.copyWith(
                    fontWeight: FontWeight.w700,
                    color: s == ApprovalStepState.current ? AppColor.white : AppColor.muted,
                  ),
                ),
        );
      },
    );
  }
}

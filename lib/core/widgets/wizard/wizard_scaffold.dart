import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/wizard/wizard_progress.dart';

/// `.wz-*`: fixed header + progress, sliding step body, back/next footer.
class WizardScaffold extends StatelessWidget {
  final String title;
  final int step;
  final int total;
  final Widget body;
  final String nextLabel;
  final VoidCallback? onNext;
  final VoidCallback onBack;
  final bool forward;

  const WizardScaffold({
    super.key,
    required this.title,
    required this.step,
    required this.total,
    required this.body,
    required this.nextLabel,
    required this.onNext,
    required this.onBack,
    this.forward = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(18.w, 8.h, 18.w, 12.h),
              child: Column(
                children: [
                  ScreenTopBar(
                    title: title,
                    trailing: Text('$step / $total', style: AppTextStyle.label),
                  ),
                  WizardProgress(total: total, current: step),
                ],
              ),
            ),
            Expanded(
              child: ClipRect(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 450),
                  switchInCurve: const Cubic(0.2, 0.8, 0.2, 1),
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, a) => _slide(child, a),
                  child: KeyedSubtree(key: ValueKey(step), child: body),
                ),
              ),
            ),
            _Footer(step: step, nextLabel: nextLabel, onNext: onNext, onBack: onBack),
          ],
        ),
      ),
    );
  }

  Widget _slide(Widget child, Animation<double> a) {
    final incoming = child.key == ValueKey(step);
    final dir = forward == incoming ? -1.0 : 1.0;
    return SlideTransition(
      position: Tween(begin: Offset(dir, 0), end: Offset.zero).animate(a),
      child: FadeTransition(opacity: a, child: child),
    );
  }
}

class _Footer extends StatelessWidget {
  final int step;
  final String nextLabel;
  final VoidCallback? onNext;
  final VoidCallback onBack;

  const _Footer({required this.step, required this.nextLabel, required this.onNext, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.background,
      padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 16.h),
      child: Row(
        children: [
          if (step > 1) ...[
            SizedBox(
              width: 110.w,
              child: CustomButton(label: context.l10n.back, variant: ButtonVariant.ghost, onPressed: onBack),
            ),
            SizedBox(width: 10.w),
          ],
          Expanded(
            child: CustomButton(label: nextLabel, onPressed: onNext),
          ),
        ],
      ),
    );
  }
}

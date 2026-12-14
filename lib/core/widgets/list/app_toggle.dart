import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// `.tg`: 46x28 switch, knob slides 250 ms with prototype ease.
class AppToggle extends StatelessWidget {
  final bool value;
  final VoidCallback onTap;

  const AppToggle({super.key, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 46.r,
          height: 28.r,
          padding: EdgeInsets.all(3.r),
          decoration: BoxDecoration(
            color: value ? AppColor.green : AppColor.toggleOff,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 250),
            curve: const Cubic(0.2, 0.8, 0.2, 1),
            alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
            child: Container(
              width: 22.r,
              height: 22.r,
              decoration: const BoxDecoration(
                color: AppColor.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: AppColor.shadow20, blurRadius: 3, offset: Offset(0, 1))],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

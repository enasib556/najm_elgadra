import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// 120x4 track; red 40 % segment sweeps (`@keyframes load`, 1.2 s, infinite).
class SplashLoadingBar extends StatefulWidget {
  const SplashLoadingBar({super.key});

  @override
  State<SplashLoadingBar> createState() => _SplashLoadingBarState();
}

class _SplashLoadingBarState extends State<SplashLoadingBar> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();
  late final _a = CurvedAnimation(parent: _c, curve: Curves.easeInOut);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = 120.w;
    final seg = w * 0.4;
    return ClipRRect(
      borderRadius: BorderRadius.circular(4.r),
      child: Container(
        width: w,
        height: 4.h,
        color: AppColor.white12,
        child: AnimatedBuilder(
          animation: _a,
          builder: (_, _) => Stack(
            children: [
              Positioned(
                left: seg * (1.6 - 4.2 * _a.value),
                top: 0,
                bottom: 0,
                width: seg,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: AppColor.red, borderRadius: BorderRadius.circular(4.r)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

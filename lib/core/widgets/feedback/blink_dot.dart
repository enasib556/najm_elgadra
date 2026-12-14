import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// Prototype `.cam .rec` (`@keyframes blink`): red dot fading in and out every 1 s.
class BlinkDot extends StatefulWidget {
  final double size;

  const BlinkDot({super.key, this.size = 8});

  @override
  State<BlinkDot> createState() => _BlinkDotState();
}

class _BlinkDotState extends State<BlinkDot> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: 1.0, end: .2).animate(_c),
      child: Container(
        width: widget.size.r,
        height: widget.size.r,
        decoration: const BoxDecoration(color: AppColor.red, shape: BoxShape.circle),
      ),
    );
  }
}

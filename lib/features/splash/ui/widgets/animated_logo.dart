import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:hr/core/utils/assets_manager.dart';

/// Splash logo: pop (0–900 ms), star spin-in (300–1400), road reveal (400–1600).
class AnimatedLogo extends StatefulWidget {
  final double size;

  const AnimatedLogo({super.key, required this.size});

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo> with SingleTickerProviderStateMixin {
  static const _ease = Cubic(0.2, 0.8, 0.2, 1);
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..forward();
  late final _pop = CurvedAnimation(
    parent: _c,
    curve: const Interval(0, 0.56, curve: _ease),
  );
  late final _star = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.19, 0.88, curve: _ease),
  );
  late final _road = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.25, 1, curve: Curves.easeOut),
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size.r;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Opacity(
        opacity: _pop.value,
        child: Transform.scale(
          scale: 0.4 + 0.6 * _pop.value,
          child: SizedBox.square(
            dimension: s,
            child: Stack(
              children: [
                SvgPicture.asset(AssetsManager.logoBase, width: s, height: s),
                ClipRect(
                  child: Align(
                    alignment: Alignment.topLeft,
                    heightFactor: _road.value,
                    child: SvgPicture.asset(AssetsManager.logoRoad, width: s, height: s),
                  ),
                ),
                Transform.rotate(
                  angle: (1 - _star.value) * -144 * pi / 180,
                  origin: Offset(s * 0.28, -s * 0.30),
                  child: Transform.scale(
                    scale: 0.3 + 0.7 * _star.value,
                    origin: Offset(s * 0.28, -s * 0.30),
                    child: SvgPicture.asset(AssetsManager.logoStar, width: s, height: s),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

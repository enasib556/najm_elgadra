import 'package:flutter/material.dart';

import 'package:hr/core/theming/app_color.dart';

/// Blue "you are here" dot with a halo (scale .6→2.4, fade, 1.8 s loop).
class MeMarker extends StatefulWidget {
  final double scale;

  const MeMarker({super.key, required this.scale});

  @override
  State<MeMarker> createState() => _MeMarkerState();
}

class _MeMarkerState extends State<MeMarker> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.scale;
    return SizedBox.square(
      dimension: 80 * k,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _c,
            builder: (_, _) {
              final t = Curves.easeOut.transform(_c.value);
              return Opacity(
                opacity: 0.7 * (1 - t),
                child: _dot(28 * k * (0.6 + 1.8 * t), AppColor.blue.withValues(alpha: 0.35)),
              );
            },
          ),
          _dot(22 * k, AppColor.white),
          _dot(15 * k, AppColor.blue),
        ],
      ),
    );
  }

  Widget _dot(double d, Color c) => Container(
    width: d,
    height: d,
    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
  );
}

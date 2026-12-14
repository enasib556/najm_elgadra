import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/success/success_data.dart';

/// `.big`: 120 px badge with two soft rings; check stroke draws itself.
class SuccessBadgeView extends StatelessWidget {
  final SuccessData data;
  final Animation<double> scale;
  final Animation<double> draw;

  const SuccessBadgeView({super.key, required this.data, required this.scale, required this.draw});

  @override
  Widget build(BuildContext context) {
    final c = data.badgeColor;
    return ScaleTransition(
      scale: scale,
      child: Container(
        width: 120.r,
        height: 120.r,
        decoration: BoxDecoration(
          color: c,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: c.withValues(alpha: 0.18), spreadRadius: 14.r),
            BoxShadow(color: c.withValues(alpha: 0.08), spreadRadius: 30.r),
          ],
        ),
        child: Center(
          child: data.badge == SuccessBadge.clock
              ? const AppIcon(AssetsManager.clockHands, size: 56, color: AppColor.white)
              : AnimatedBuilder(
                  animation: draw,
                  builder: (_, _) => CustomPaint(size: Size.square(60.r), painter: _CheckPainter(draw.value)),
                ),
        ),
      ),
    );
  }
}

/// Path "M5 12.5l4.5 4.5L19 7.5" (24 viewBox), stroke 2.6, drawn by [t].
class _CheckPainter extends CustomPainter {
  final double t;

  _CheckPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 24;
    final path = Path()
      ..moveTo(5 * k, 12.5 * k)
      ..lineTo(9.5 * k, 17 * k)
      ..lineTo(19 * k, 7.5 * k);
    final paint = Paint()
      ..color = AppColor.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6 * k
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final m in path.computeMetrics()) {
      canvas.drawPath(m.extractPath(0, m.length * t), paint);
    }
  }

  @override
  bool shouldRepaint(_CheckPainter old) => old.t != t;
}

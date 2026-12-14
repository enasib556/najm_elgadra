import 'package:flutter/material.dart';

/// Paints a dashed rounded-rect border around [child].
class DashedBorder extends StatelessWidget {
  final Widget child;
  final Color color;
  final double radius;
  final double strokeWidth;
  final double dash;
  final double gap;

  const DashedBorder({
    super.key,
    required this.child,
    required this.color,
    this.radius = 14,
    this.strokeWidth = 1.5,
    this.dash = 5,
    this.gap = 4,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(foregroundPainter: _DashPainter(color, radius, strokeWidth, dash, gap), child: child);
  }
}

class _DashPainter extends CustomPainter {
  final Color color;
  final double radius, stroke, dash, gap;

  _DashPainter(this.color, this.radius, this.stroke, this.dash, this.gap);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final rect = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)).deflate(stroke / 2);
    for (final metric in (Path()..addRRect(rect)).computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => old.color != color;
}

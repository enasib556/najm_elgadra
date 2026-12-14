import 'package:flutter/material.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/features/punch/ui/widgets/map/map_geometry.dart';
import 'package:hr/features/punch/ui/widgets/map/map_shapes.dart';

/// Site geofence: dashed red circle breathing .9 ↔ .55 opacity (2.6 s).
class FenceLayer extends StatefulWidget {
  final bool inside;

  const FenceLayer({super.key, this.inside = false});

  @override
  State<FenceLayer> createState() => _FenceLayerState();
}

class _FenceLayerState extends State<FenceLayer> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: 0.9, end: 0.55).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: CustomPaint(painter: _FencePainter(widget.inside ? AppColor.green : AppColor.red), size: Size.infinite),
    );
  }
}

class _FencePainter extends CustomPainter {
  final Color color;

  _FencePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final g = MapGeometry(size);
    final c = g.map(MapShapes.site);
    final r = MapShapes.fenceRadius * g.scale;
    canvas.drawCircle(c, r, Paint()..color = color.withValues(alpha: 0.12));
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final metric = (Path()..addOval(Rect.fromCircle(center: c, radius: r))).computeMetrics().first;
    for (var d = 0.0; d < metric.length; d += 11 * g.scale) {
      canvas.drawPath(metric.extractPath(d, d + 6 * g.scale), stroke);
    }
  }

  @override
  bool shouldRepaint(covariant _FencePainter oldDelegate) => oldDelegate.color != color;
}

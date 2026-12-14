import 'package:flutter/material.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/features/punch/ui/widgets/map/map_geometry.dart';
import 'package:hr/features/punch/ui/widgets/map/map_shapes.dart';

/// Static city map: blocks, park, roads, dashed lanes and the site pin.
class CityMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final g = MapGeometry(size);
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColor.mapBg);
    canvas.save();
    canvas.translate(g.origin.dx, g.origin.dy);
    canvas.scale(g.scale);
    final block = Paint()..color = AppColor.mapBlock;
    for (final r in MapShapes.blocks) {
      canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(8)), block);
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(150, 120, 170, 200), const Radius.circular(10)),
      Paint()..color = AppColor.mapPark,
    );
    final road = Paint()
      ..color = AppColor.white
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.round;
    for (final (a, b) in MapShapes.roads) {
      canvas.drawLine(a, b, road);
    }
    final lane = Paint()
      ..color = AppColor.mapLane
      ..strokeWidth = 3;
    for (final (a, b) in MapShapes.lanes) {
      MapShapes.dashLine(canvas, a, b, lane, 10, 8);
    }
    canvas.translate(236, 225);
    canvas.drawPath(MapShapes.pin(), Paint()..color = AppColor.navy);
    canvas.drawPath(MapShapes.star(), Paint()..color = AppColor.red);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

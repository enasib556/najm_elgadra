import 'package:flutter/material.dart';

/// Geometry copied from the prototype map SVG (viewBox 470x620).
abstract final class MapShapes {
  /// Where the user marker starts its walk-in (map viewBox 470x620).
  static const Offset meStart = Offset(420, 560);

  static const List<Rect> blocks = [
    Rect.fromLTWH(20, 30, 120, 90),
    Rect.fromLTWH(170, 30, 140, 60),
    Rect.fromLTWH(340, 20, 110, 120),
    Rect.fromLTWH(20, 160, 90, 140),
    Rect.fromLTWH(330, 180, 120, 100),
    Rect.fromLTWH(20, 340, 130, 110),
    Rect.fromLTWH(320, 320, 130, 150),
    Rect.fromLTWH(40, 490, 160, 110),
    Rect.fromLTWH(240, 500, 200, 100),
  ];

  static const List<(Offset, Offset)> roads = [
    (Offset(0, 140), Offset(470, 140)),
    (Offset(0, 310), Offset(470, 310)),
    (Offset(0, 475), Offset(470, 475)),
    (Offset(155, 0), Offset(155, 620)),
    (Offset(318, 0), Offset(318, 620)),
  ];

  static const List<(Offset, Offset)> lanes = [(Offset(0, 310), Offset(470, 310)), (Offset(318, 0), Offset(318, 620))];

  static const Offset site = Offset(236, 225);
  static const double fenceRadius = 92;

  static void dashLine(Canvas c, Offset a, Offset b, Paint p, double dash, double gap) {
    final total = (b - a).distance;
    final dir = (b - a) / total;
    for (var d = 0.0; d < total; d += dash + gap) {
      c.drawLine(a + dir * d, a + dir * (d + dash).clamp(0, total), p);
    }
  }

  static Path pin() => Path()
    ..moveTo(0, -34)
    ..cubicTo(-11, -34, -19, -26, -19, -15)
    ..cubicTo(-19, -1, 0, 16, 0, 16)
    ..cubicTo(0, 16, 19, -1, 19, -15)
    ..cubicTo(19, -26, 11, -34, 0, -34)
    ..close();

  static Path star() {
    const pts = [
      Offset(0, -26),
      Offset(2.8, -19.4),
      Offset(9.9, -18.9),
      Offset(4.5, -14.3),
      Offset(6.2, -7.4),
      Offset(0, -11.2),
      Offset(-6.2, -7.4),
      Offset(-4.5, -14.3),
      Offset(-9.9, -18.9),
      Offset(-2.8, -19.4),
    ];
    return Path()..addPolygon(pts, true);
  }
}

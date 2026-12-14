import 'dart:math';
import 'dart:ui';

/// Maps the prototype map viewBox (470x620, "xMidYMid slice", 40 px bleed)
/// onto the widget size.
class MapGeometry {
  static const Size view = Size(470, 620);
  final Size size;
  late final double scale;
  late final Offset origin;

  MapGeometry(this.size) {
    final box = Size(size.width + 80, size.height + 80);
    scale = max(box.width / view.width, box.height / view.height);
    origin = Offset(-40 + (box.width - view.width * scale) / 2, -40 + (box.height - view.height * scale) / 2);
  }

  Offset map(Offset p) => origin + p * scale;
}

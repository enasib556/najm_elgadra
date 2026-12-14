// Renders launcher-icon PNGs from the SVG logo. Run: flutter test tool/render_icons_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _render(String svgPath, String outPath, {double size = 1024}) async {
  final info = await vg.loadPicture(SvgStringLoader(File(svgPath).readAsStringSync()), null);
  final rec = ui.PictureRecorder();
  final canvas = ui.Canvas(rec);
  canvas.scale(size / info.size.width, size / info.size.height);
  canvas.drawPicture(info.picture);
  final img = await rec.endRecording().toImage(size.toInt(), size.toInt());
  final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
  File(outPath).writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  testWidgets('render icons', (t) async {
    await t.runAsync(() async {
      await _render('assets/images/app_icon_square.svg', 'assets/launcher/app_icon.png');
      await _render('assets/images/app_icon_foreground.svg', 'assets/launcher/app_icon_foreground.png');
    });
  });
}

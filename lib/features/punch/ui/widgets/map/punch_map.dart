import 'package:flutter/material.dart';

import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';
import 'package:hr/features/punch/ui/widgets/map/city_map_painter.dart';
import 'package:hr/features/punch/ui/widgets/map/fence_layer.dart';
import 'package:hr/features/punch/ui/widgets/map/map_geometry.dart';
import 'package:hr/features/punch/ui/widgets/map/map_shapes.dart';
import 'package:hr/features/punch/ui/widgets/map/me_marker.dart';

/// Stylised map: nearest site's geofence + the user's real position (scaled so
/// the fence radius matches the site radius), travelling in along [motion].
class PunchMap extends StatelessWidget {
  final Animation<double> motion;
  final PunchState state;

  const PunchMap({super.key, required this.motion, required this.state});

  /// User position in map view coordinates (clamped to stay visible).
  Offset _target() {
    final radius = state.ctx?.radius, off = state.offset;
    if (radius == null || radius <= 0 || off == null) return MapShapes.meStart;
    final k = MapShapes.fenceRadius / radius;
    final p = MapShapes.site + Offset(off.dx * k, -off.dy * k);
    const v = MapGeometry.view;
    return Offset(p.dx.clamp(40, v.width - 40), p.dy.clamp(40, v.height - 160));
  }

  @override
  Widget build(BuildContext context) {
    final target = _target();
    return LayoutBuilder(
      builder: (context, c) {
        final g = MapGeometry(c.biggest);
        return ClipRect(
          child: Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: CityMapPainter())),
              Positioned.fill(child: FenceLayer(inside: state.canPunch || state.status == PunchStatus.done)),
              if (state.resolved && state.offset != null)
                AnimatedBuilder(
                  animation: motion,
                  child: MeMarker(scale: g.scale),
                  builder: (_, child) {
                    final p = g.map(Offset.lerp(MapShapes.meStart, target, motion.value)!);
                    return Positioned(left: p.dx - 40 * g.scale, top: p.dy - 40 * g.scale, child: child!);
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

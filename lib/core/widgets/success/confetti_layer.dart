import 'dart:math';

import 'package:flutter/material.dart';

import 'package:hr/core/theming/app_color.dart';

/// 46 falling pieces (`@keyframes fall`): 900 px drop, 540° spin, fade to .2.
class ConfettiLayer extends StatefulWidget {
  const ConfettiLayer({super.key});

  @override
  State<ConfettiLayer> createState() => _ConfettiLayerState();
}

class _ConfettiLayerState extends State<ConfettiLayer> with SingleTickerProviderStateMixin {
  static const _colors = [AppColor.red, AppColor.yellow, AppColor.mint, AppColor.blueSoft, AppColor.white];
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 4500))..forward();
  final _rnd = Random(7);
  late final _pieces = List.generate(
    46,
    (i) => (
      x: _rnd.nextDouble(),
      delay: 0.6 + _rnd.nextDouble() * 0.7,
      dur: 1.8 + _rnd.nextDouble() * 1.4,
      color: _colors[i % 5],
    ),
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) {
          final secs = _c.value * 4.5;
          return Stack(children: [for (final p in _pieces) _piece(context, p, secs)]);
        },
      ),
    );
  }

  Widget _piece(BuildContext context, ({double x, double delay, double dur, Color color}) p, double secs) {
    final t = ((secs - p.delay) / p.dur).clamp(0.0, 1.0);
    if (secs < p.delay) return const SizedBox.shrink();
    final eased = Curves.easeIn.transform(t);
    return Positioned(
      left: p.x * MediaQuery.sizeOf(context).width,
      top: -10 + 900 * eased,
      child: Opacity(
        opacity: 1 - 0.8 * eased,
        child: Transform.rotate(
          angle: eased * 3 * pi,
          child: Container(
            width: 8,
            height: 12,
            decoration: BoxDecoration(color: p.color, borderRadius: BorderRadius.circular(2)),
          ),
        ),
      ),
    );
  }
}

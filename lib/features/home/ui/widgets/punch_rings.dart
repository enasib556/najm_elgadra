import 'package:flutter/material.dart';

/// Two rings expanding from .92 to 1.25 and fading (2.4 s, second offset 1.2 s).
class PunchRings extends StatefulWidget {
  final double size;
  final Color color;

  const PunchRings({super.key, required this.size, required this.color});

  @override
  State<PunchRings> createState() => _PunchRingsState();
}

class _PunchRingsState extends State<PunchRings> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _ring(double t) {
    final v = Curves.easeOut.transform(t);
    return Opacity(
      opacity: 1 - v,
      child: Transform.scale(
        scale: 0.92 + 0.33 * v,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: widget.color, width: 2),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Stack(alignment: Alignment.center, children: [_ring(_c.value), _ring((_c.value + 0.5) % 1)]),
    );
  }
}

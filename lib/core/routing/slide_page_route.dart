import 'package:flutter/material.dart';

/// Prototype transition: new page slides in from the start edge with fade,
/// curve cubic-bezier(.2,.8,.2,1), 500 ms.
class SlidePageRoute<T> extends PageRouteBuilder<T> {
  static const Curve ease = Cubic(0.2, 0.8, 0.2, 1);

  SlidePageRoute({required Widget page, super.settings})
    : super(
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, _, _) => page,
        transitionsBuilder: (_, animation, secondary, child) {
          final curved = CurvedAnimation(parent: animation, curve: ease);
          final out = CurvedAnimation(parent: secondary, curve: ease);
          return SlideTransition(
            position: Tween(begin: const Offset(-1, 0), end: Offset.zero).animate(curved),
            child: FadeTransition(
              opacity: Tween(begin: 1.0, end: 0.0).animate(out),
              child: FadeTransition(opacity: curved, child: child),
            ),
          );
        },
      );
}

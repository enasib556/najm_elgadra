import 'package:flutter/material.dart';

import 'package:hr/core/widgets/success/success_data.dart';
import 'package:hr/core/widgets/success/success_overlay.dart';

/// Pushes the success overlay; resolves when its button is tapped.
Future<void> showSuccess(BuildContext context, SuccessData data) {
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (_, _, _) => SuccessOverlay(data: data),
      transitionsBuilder: (_, a, _, child) =>
          a.status == AnimationStatus.reverse ? FadeTransition(opacity: a, child: child) : child,
    ),
  );
}

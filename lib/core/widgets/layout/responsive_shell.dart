import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// App-wide responsive frame (Android + iOS, phones + tablets).
///
/// * Phones: full width; sizes scale from the 390x844 design.
/// * Tablets / wide windows: content is centred at [maxContentWidth] and the
///   design scale is capped (as if the screen were [maxScaleWidth] wide) so
///   controls do not blow up.
/// * System text scale is kept but clamped to 0.9–1.3 so layouts stay intact.
class ResponsiveShell extends StatefulWidget {
  static const Size designSize = Size(390, 844);
  static const double maxContentWidth = 600;
  static const double maxScaleWidth = 470;

  final Widget child;

  const ResponsiveShell({super.key, required this.child});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  Size? _last;

  /// Mirrors ScreenUtilInit: force every descendant to pick up new sizes.
  void _rebuildTree(Element e) {
    e.markNeedsBuild();
    e.visitChildren(_rebuildTree);
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final width = min(mq.size.width, ResponsiveShell.maxContentWidth);
    ScreenUtil.configure(
      data: mq.copyWith(size: Size(min(width, ResponsiveShell.maxScaleWidth), mq.size.height)),
      designSize: ResponsiveShell.designSize,
      minTextAdapt: true,
      splitScreenMode: false,
    );
    if (_last != null && _last != mq.size) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) (context as Element).visitChildren(_rebuildTree);
      });
    }
    _last = mq.size;
    final inner = MediaQuery(
      data: mq.copyWith(
        size: Size(width, mq.size.height),
        textScaler: mq.textScaler.clamp(minScaleFactor: 0.9, maxScaleFactor: 1.3),
      ),
      child: widget.child,
    );
    if (mq.size.width <= ResponsiveShell.maxContentWidth) return inner;
    return ColoredBox(
      color: AppColor.background,
      child: Center(
        child: SizedBox(
          width: width,
          child: ClipRect(child: inner),
        ),
      ),
    );
  }
}

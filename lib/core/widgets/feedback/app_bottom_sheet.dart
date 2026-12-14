import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// `.calw/.cal`: scrim fades in (300 ms) and sheet slides up (450 ms).
Future<T?> showAppSheet<T>(BuildContext context, WidgetBuilder builder) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: AppColor.scrim,
    transitionDuration: const Duration(milliseconds: 450),
    pageBuilder: (ctx, _, _) => Align(
      alignment: Alignment.bottomCenter,
      child: _SheetBody(child: builder(ctx)),
    ),
    transitionBuilder: (_, anim, _, child) {
      final curved = CurvedAnimation(parent: anim, curve: const Cubic(0.2, 0.8, 0.2, 1));
      return SlideTransition(
        position: Tween(begin: const Offset(0, 1), end: Offset.zero).animate(curved),
        child: child,
      );
    },
  );
}

class _SheetBody extends StatelessWidget {
  final Widget child;

  const _SheetBody({required this.child});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.background,
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 34.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 5.h,
                margin: EdgeInsets.only(bottom: 14.h),
                decoration: BoxDecoration(color: AppColor.grab, borderRadius: BorderRadius.circular(3.r)),
              ),
            ),
            Flexible(child: SingleChildScrollView(child: child)),
          ],
        ),
      ),
    );
  }
}

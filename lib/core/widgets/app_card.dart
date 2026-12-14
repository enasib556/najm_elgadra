import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';

/// `.card`: white, radius 18, soft shadow; optional selected navy ring.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final bool selected;
  final Color? color;
  final Color? ringColor;
  final EdgeInsetsGeometry? margin;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 18,
    this.selected = false,
    this.color,
    this.ringColor,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final ring = ringColor ?? (selected ? AppColor.navyText : null);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: margin,
      padding: padding ?? EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: color ?? AppColor.card,
        borderRadius: BorderRadius.circular(radius.r),
        boxShadow: AppShadow.card,
        border: ring == null ? null : Border.all(color: ring, width: 2),
      ),
      child: child,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';

/// `.ibtn`: 40x40 white rounded icon button, optional red notification dot.
class IconSquareButton extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;
  final bool dot;
  final double size;
  final Color? background;
  final Color? iconColor;
  final bool shadow;
  final String? tooltip;

  const IconSquareButton({
    super.key,
    required this.icon,
    this.onTap,
    this.dot = false,
    this.size = 40,
    this.background,
    this.iconColor,
    this.shadow = true,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: tooltip,
      child: AppPressable(
        onTap: onTap,
        scale: 0.94,
        child: Container(
          width: size.r,
          height: size.r,
          decoration: BoxDecoration(
            color: background ?? AppColor.card,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: shadow ? AppShadow.card : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              AppIcon(icon, color: iconColor, size: size * 0.5),
              if (dot)
                PositionedDirectional(
                  top: 9.r,
                  end: 10.r,
                  child: Container(
                    width: 8.r,
                    height: 8.r,
                    decoration: BoxDecoration(
                      color: AppColor.red,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColor.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

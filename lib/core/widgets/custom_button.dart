import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_pressable.dart';

enum ButtonVariant { navy, red, ghost, white, soft }

/// `.btn`: 54 high, radius 16, ripple, press scale .98, disabled opacity .38.
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final double height;
  final bool loading;
  final Widget? leading;
  final Color? textColor;
  final double fontSize;

  const CustomButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = ButtonVariant.navy,
    this.height = 54,
    this.loading = false,
    this.leading,
    this.textColor,
    this.fontSize = 16,
  });

  Color get _bg => switch (variant) {
    ButtonVariant.navy => AppColor.navy,
    ButtonVariant.red => AppColor.red,
    ButtonVariant.ghost || ButtonVariant.white => AppColor.card,
    ButtonVariant.soft => AppColor.background,
  };

  Color get _fg =>
      textColor ?? (variant == ButtonVariant.navy || variant == ButtonVariant.red ? AppColor.white : AppColor.navyText);

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.r),
      side: variant == ButtonVariant.ghost ? BorderSide(color: AppColor.line, width: 1.5) : BorderSide.none,
    );
    return AnimatedOpacity(
      opacity: onPressed == null ? 0.38 : 1,
      duration: const Duration(milliseconds: 300),
      child: AppPressable(
        scale: 0.98,
        child: Material(
          color: _bg,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            splashColor: AppColor.white45,
            child: SizedBox(
              height: height.h,
              width: double.infinity,
              child: Center(child: loading ? _spinner() : _content()),
            ),
          ),
        ),
      ),
    );
  }

  Widget _spinner() => SizedBox(
    width: 20.r,
    height: 20.r,
    child: CircularProgressIndicator(strokeWidth: 2.5, color: _fg, backgroundColor: _fg.withValues(alpha: 0.3)),
  );

  Widget _content() => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (leading != null) ...[leading!, SizedBox(width: 8.w)],
      Flexible(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyle.font16W700.copyWith(color: _fg, fontSize: fontSize.sp),
        ),
      ),
    ],
  );
}

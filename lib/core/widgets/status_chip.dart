import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

enum ChipTone { green, amber, red, blue, neutral, navy, white }

/// `.chip` from Figma Chip component set (Tone variants).
class StatusChip extends StatelessWidget {
  final String label;
  final ChipTone tone;
  final Widget? leading;
  final double? height;

  const StatusChip(this.label, {super.key, this.tone = ChipTone.neutral, this.leading, this.height});

  (Color, Color) get _colors => switch (tone) {
    ChipTone.green => (AppColor.greenPale, AppColor.green),
    ChipTone.amber => (AppColor.amberPale, AppColor.amber),
    ChipTone.red => (AppColor.redPale, AppColor.red),
    ChipTone.blue => (AppColor.bluePale, AppColor.blue),
    ChipTone.neutral => (AppColor.background, AppColor.ink2),
    ChipTone.navy => (AppColor.navy, AppColor.white),
    ChipTone.white => (AppColor.card, AppColor.ink2),
  };

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _colors;
    return Container(
      height: height?.h,
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 3.h),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20.r)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, SizedBox(width: 5.w)],
          Text(label, style: AppTextStyle.font11_5W600.copyWith(color: fg)),
        ],
      ),
    );
  }
}

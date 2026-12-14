import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

enum NoteTone { blue, amber }

/// `.info-note`: tinted note with info icon.
class InfoNote extends StatelessWidget {
  final String text;
  final NoteTone tone;
  final double bottom;

  const InfoNote(this.text, {super.key, this.tone = NoteTone.blue, this.bottom = 12});

  @override
  Widget build(BuildContext context) {
    final amber = tone == NoteTone.amber;
    return Container(
      margin: EdgeInsets.only(bottom: bottom.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: amber ? AppColor.amberPale : AppColor.bluePale,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIcon(AssetsManager.info, size: 18, color: amber ? AppColor.amber : AppColor.blue),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(text, style: AppTextStyle.font12W400.copyWith(color: AppColor.ink2, height: 1.6)),
          ),
        ],
      ),
    );
  }
}

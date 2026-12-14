import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.io`: "In 8:09 PM   Out 7:40 AM"; [outColor] highlights a missing out.
class InOutTimes extends StatelessWidget {
  final String timeIn;
  final String timeOut;
  final Color? outColor;

  const InOutTimes({super.key, required this.timeIn, required this.timeOut, this.outColor});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Wrap(
      spacing: 12.w,
      runSpacing: 2.h,
      children: [_Part(l.inLabel, timeIn, null), _Part(l.outLabel, timeOut, outColor)],
    );
  }
}

class _Part extends StatelessWidget {
  final String label, value;
  final Color? color;

  const _Part(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: '$label ',
          style: AppTextStyle.font11W400.copyWith(color: AppColor.muted),
        ),
        TextSpan(
          text: value,
          style: AppTextStyle.font13W600.copyWith(color: color ?? AppColor.ink),
        ),
      ],
    ),
  );
}

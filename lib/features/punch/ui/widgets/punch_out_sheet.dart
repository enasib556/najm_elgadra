import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';

/// Asked before every clock-out: it ends the day and is easy to tap by
/// mistake, as the button sits where "clock in" was.
Future<bool> confirmPunchOut(BuildContext context, DateTime? checkInAt) async =>
    await showAppSheet<bool>(context, (ctx) {
      final l = ctx.l10n;
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.punchOutConfirm, textAlign: TextAlign.center, style: AppTextStyle.font17W700),
          SizedBox(height: 8.h),
          Text(
            [if (checkInAt != null) l.punchedInAt(Fmt.time(checkInAt)), l.punchOutConfirmHint].join('\n'),
            textAlign: TextAlign.center,
            style: AppTextStyle.font13_5W400.copyWith(color: AppColor.muted),
          ),
          SizedBox(height: 18.h),
          CustomButton(label: l.punchOutYes, variant: ButtonVariant.red, onPressed: () => Navigator.of(ctx).pop(true)),
          SizedBox(height: 10.h),
          CustomButton(
            label: l.punchOutNo,
            variant: ButtonVariant.ghost,
            onPressed: () => Navigator.of(ctx).pop(false),
          ),
        ],
      );
    }) ??
    false;

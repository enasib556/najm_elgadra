import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/features/auth/logic/login_cubit/login_state.dart';

/// Login refused with `DEVICE_NOT_REGISTERED`: the server message, the
/// request it raised for the admin, and what to do next.
Future<void> showDeviceBlock(BuildContext context, DeviceBlock d) => showAppSheet(context, (ctx) {
  final l = ctx.l10n;
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Center(
        child: Container(
          padding: EdgeInsets.all(14.r),
          decoration: BoxDecoration(color: AppColor.amber.withValues(alpha: .15), shape: BoxShape.circle),
          child: Icon(Icons.phonelink_lock_rounded, size: 30.r, color: AppColor.amber),
        ),
      ),
      SizedBox(height: 12.h),
      Text(l.deviceNotActive, textAlign: TextAlign.center, style: AppTextStyle.font17W700),
      SizedBox(height: 8.h),
      Text(
        d.message,
        textAlign: TextAlign.center,
        style: AppTextStyle.font13_5W400.copyWith(color: AppColor.muted),
      ),
      SizedBox(height: 14.h),
      if (d.requestCode != null)
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Row(
            children: [
              Text(l.requestNumber, style: AppTextStyle.label),
              const Spacer(),
              Text(d.requestCode!, style: AppTextStyle.font14W700),
            ],
          ),
        ),
      InfoNote(d.alreadyAsked ? l.deviceAlreadyAsked : l.deviceWaitApproval, tone: NoteTone.amber),
      CustomButton(label: l.gotIt, onPressed: () => Navigator.of(ctx).pop()),
    ],
  );
});

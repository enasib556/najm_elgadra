import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';

/// Camera refused or not working: how to go on, so nobody is stuck.
class CameraProblem extends StatelessWidget {
  final String code;
  final VoidCallback onRetry;
  final VoidCallback onSystemCamera;

  const CameraProblem({super.key, required this.code, required this.onRetry, required this.onSystemCamera});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final denied = code.startsWith('CameraAccess');
    return Padding(
      padding: EdgeInsets.all(24.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.no_photography_outlined, size: 44.r, color: AppColor.white),
          SizedBox(height: 14.h),
          Text(
            denied ? l.cameraDenied : l.cameraFailed,
            textAlign: TextAlign.center,
            style: AppTextStyle.font14_5W700.copyWith(color: AppColor.white),
          ),
          SizedBox(height: 20.h),
          CustomButton(label: l.retry, variant: ButtonVariant.red, onPressed: onRetry),
          SizedBox(height: 10.h),
          CustomButton(
            label: denied ? l.openSettings : l.useSystemCamera,
            variant: ButtonVariant.ghost,
            onPressed: denied ? Geolocator.openAppSettings : onSystemCamera,
          ),
          SizedBox(height: 10.h),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.cameraClose, style: AppTextStyle.font14W700.copyWith(color: AppColor.white)),
          ),
        ],
      ),
    );
  }
}

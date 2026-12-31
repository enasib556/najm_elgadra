import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/widgets/custom_button.dart';

/// Bottom of the camera: close / shutter / flip, then retake / use.
class CameraControls extends StatelessWidget {
  final bool faceHint;
  final bool taken;
  final VoidCallback? onTake;
  final VoidCallback? onFlip;
  final VoidCallback onRetake;
  final VoidCallback onUse;

  const CameraControls({
    super.key,
    required this.faceHint,
    required this.taken,
    required this.onTake,
    required this.onFlip,
    required this.onRetake,
    required this.onUse,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(18.w, 14.h, 18.w, 18.h),
      child: taken
          ? Row(
              children: [
                Expanded(
                  child: CustomButton(label: l.retakePhoto, variant: ButtonVariant.ghost, onPressed: onRetake),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: CustomButton(label: l.usePhoto, variant: ButtonVariant.red, onPressed: onUse),
                ),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (faceHint) ...[
                  Text(
                    l.selfieHint,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.font13_5W400.copyWith(color: AppColor.white),
                  ),
                  SizedBox(height: 12.h),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _icon(Icons.close_rounded, l.cameraClose, () => Navigator.of(context).pop()),
                    _shutter(l.takePhoto),
                    _icon(Icons.flip_camera_android_rounded, l.cameraFlip, onFlip),
                  ],
                ),
              ],
            ),
    );
  }

  Widget _icon(IconData icon, String label, VoidCallback? onTap) => SizedBox.square(
    dimension: 48.r,
    child: IconButton(
      tooltip: label,
      onPressed: onTap,
      icon: Icon(icon, size: 28.r, color: AppColor.white),
    ),
  );

  Widget _shutter(String label) => Semantics(
    button: true,
    label: label,
    child: Opacity(
      opacity: onTake == null ? .4 : 1,
      child: AppPressable(
        scale: .9,
        onTap: onTake,
        child: Container(
          width: 76.r,
          height: 76.r,
          padding: EdgeInsets.all(5.r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColor.white, width: 3),
          ),
          child: const DecoratedBox(
            decoration: BoxDecoration(color: AppColor.white, shape: BoxShape.circle),
          ),
        ),
      ),
    ),
  );
}

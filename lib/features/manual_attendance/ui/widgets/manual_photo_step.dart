import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/widgets/feedback/blink_dot.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_cubit.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_state.dart';
import 'package:hr/features/manual_attendance/ui/widgets/manual_details_step.dart';

/// Step 3: proof photo from the real camera, stamped with site and time.
class ManualPhotoStep extends StatelessWidget {
  final ManualState state;

  const ManualPhotoStep({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final photo = state.photo;
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Text(l.photoProof, style: AppTextStyle.font16W700),
        SizedBox(height: 4.h),
        InfoNote(l.photoNote),
        AspectRatio(
          aspectRatio: 4 / 3,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: Color(0xFF1B2741)),
                if (photo == null)
                  Center(
                    child: AppIcon(AssetsManager.cameraBody, size: 44, color: AppColor.white.withValues(alpha: .5)),
                  )
                else
                  TweenAnimationBuilder<double>(
                    key: ValueKey(photo.path),
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 450),
                    builder: (_, v, child) => Opacity(opacity: v, child: child),
                    child: Image.file(File(photo.path), fit: BoxFit.cover),
                  ),
                // `.cam .rec` while waiting, `.flash` right after the shot.
                if (photo == null)
                  PositionedDirectional(top: 12.h, start: 12.w, child: const BlinkDot())
                else
                  IgnorePointer(
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey('flash${photo.path}'),
                      tween: Tween(begin: .9, end: 0),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOut,
                      builder: (_, v, _) => ColoredBox(color: AppColor.white.withValues(alpha: v)),
                    ),
                  ),
                PositionedDirectional(
                  start: 10.w,
                  end: 10.w,
                  bottom: 10.h,
                  child: _Tag(state: state),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Center(
          child: AppPressable(
            scale: .9,
            onTap: () async {
              final cubit = context.read<ManualCubit>();
              final f = await CameraService.takePhoto(context);
              if (f != null && !cubit.isClosed) cubit.setPhoto(f);
            },
            child: Container(
              width: 72.r,
              height: 72.r,
              padding: EdgeInsets.all(5.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColor.red, width: 3),
              ),
              child: const DecoratedBox(
                decoration: BoxDecoration(color: AppColor.red, shape: BoxShape.circle),
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          photo == null ? l.takeProofPhoto : l.photoTaken,
          textAlign: TextAlign.center,
          style: AppTextStyle.font13W700.copyWith(color: photo == null ? AppColor.muted : AppColor.green),
        ),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  final ManualState state;

  const _Tag({required this.state});

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle.font11W600.copyWith(color: AppColor.white);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        children: [
          Expanded(child: Text(ManualDetailsStep.siteName(context, state.projectId), style: style, maxLines: 1)),
          Text('${TimeOfDay.now().format(context)} • GPS ✓', style: style),
        ],
      ),
    );
  }
}

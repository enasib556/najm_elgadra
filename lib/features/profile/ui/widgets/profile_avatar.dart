import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/user_model.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';
import 'package:hr/core/widgets/list/initials_avatar.dart';
import 'package:hr/features/profile/data/repo/profile_repo.dart';

/// Profile photo (or initials) with a camera badge that uploads a new one.
class ProfileAvatar extends StatefulWidget {
  final UserModel user;

  const ProfileAvatar({super.key, required this.user});

  @override
  State<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<ProfileAvatar> {
  bool _busy = false;

  Future<void> _change() async {
    final l = context.l10n;
    final i = await pickOption(context, title: l.changePhoto, options: [l.fromCamera, l.fromGallery]);
    if (i == null || !mounted) return;
    final XFile? f;
    if (i == 0) {
      f = await CameraService.takeSelfie(context);
    } else {
      f = await ImagePicker().pickImage(source: ImageSource.gallery, maxWidth: 720, imageQuality: 70);
    }
    if (f == null || !mounted) return;
    setState(() => _busy = true);
    final r = await getIt<ProfileRepo>().uploadAvatar(await CameraService.dataUrl(f));
    if (!mounted) return;
    final err = r.when(success: (_) => null, failure: (e) => e.getAllError());
    if (err == null) {
      // Same url may come back with a new picture behind it.
      PaintingBinding.instance.imageCache
        ..clear()
        ..clearLiveImages();
      await getIt<SessionCubit>().refresh();
    }
    if (!mounted) return;
    setState(() => _busy = false);
    AppToast.show(context, err ?? l.photoUpdated, success: err == null);
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    return GestureDetector(
      onTap: _busy ? null : _change,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          InitialsAvatar(
            u.initials,
            photo: u.avatar,
            size: 84,
            radius: 28,
            fontSize: 30,
            gradient: u.role == UserRole.employee ? AppGradient.avatar : AppGradient.avatarRed,
          ),
          if (_busy)
            Positioned.fill(
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(28.r)),
                child: SizedBox.square(
                  dimension: 26.r,
                  child: const CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                ),
              ),
            ),
          PositionedDirectional(
            bottom: -4.r,
            end: -4.r,
            child: Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: AppColor.red,
                shape: BoxShape.circle,
                border: Border.all(color: AppColor.card, width: 2.5),
              ),
              child: Icon(Icons.photo_camera_rounded, size: 15.r, color: AppColor.white),
            ),
          ),
        ],
      ),
    );
  }
}

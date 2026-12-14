import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/icon_square_button.dart';
import 'package:hr/core/widgets/list/initials_avatar.dart';

/// `.hello`: avatar, greeting caption + name, bell button.
class HelloHeader extends StatelessWidget {
  final String initials;
  final String? photo;
  final String caption;
  final String name;
  final bool unread;
  final VoidCallback onBell;
  final Gradient? gradient;

  const HelloHeader({
    super.key,
    required this.initials,
    this.photo,
    required this.caption,
    required this.name,
    required this.onBell,
    this.unread = true,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 2.h, bottom: 18.h),
      child: Row(
        children: [
          InitialsAvatar(initials, photo: photo, gradient: gradient ?? AppGradient.avatar),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(caption, style: AppTextStyle.label),
                Text(name, style: AppTextStyle.font19W700),
              ],
            ),
          ),
          IconSquareButton(icon: AssetsManager.bell, dot: unread, tooltip: context.l10n.inboxTitle, onTap: onBell),
        ],
      ),
    );
  }
}

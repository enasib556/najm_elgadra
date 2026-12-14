import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/list/initials_avatar.dart';

/// `.emp`: avatar + name + subtitle + trailing; navy ring when selected.
class PersonTile extends StatelessWidget {
  final String initials;
  final String name;
  final String subtitle;
  final bool selected;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Gradient avatarGradient;
  final Color? background;
  final Color? ring;

  const PersonTile({
    super.key,
    required this.initials,
    required this.name,
    required this.subtitle,
    this.selected = false,
    this.trailing,
    this.onTap,
    this.avatarGradient = AppGradient.avatar,
    this.background,
    this.ring,
  });

  @override
  Widget build(BuildContext context) {
    final border = ring ?? (selected ? AppColor.navyText : null);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(bottom: 7.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: background ?? AppColor.card,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: AppShadow.card,
          border: border == null ? null : Border.all(color: border, width: ring != null ? 1.5 : 2),
        ),
        child: Row(
          children: [
            InitialsAvatar(initials, size: 38, radius: 12, fontSize: 14, gradient: avatarGradient),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTextStyle.font14W700),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.font11_5W400.copyWith(color: AppColor.muted),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[SizedBox(width: 8.w), trailing!],
          ],
        ),
      ),
    );
  }
}

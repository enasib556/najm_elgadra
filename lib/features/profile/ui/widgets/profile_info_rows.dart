import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/app_features/session_cubit/user_model.dart';

/// `.kvb`: read-only key/value rows.
class ProfileInfoRows extends StatelessWidget {
  final UserModel user;

  const ProfileInfoRows({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final rows = [
      (AssetsManager.user, l.nameLabel, user.displayName(context.lang)),
      (AssetsManager.hash, l.employeeCode, user.code),
      if (user.identityNumber != null) (AssetsManager.idCard, l.nationalId, user.identityNumber!),
      if (user.jobTitle != null) (AssetsManager.briefcase, l.jobLabel, user.jobTitle!),
      if (user.department != null) (AssetsManager.briefcase, l.departmentLabel, user.department!),
    ];
    return AppCard(
      padding: EdgeInsets.zero,
      margin: EdgeInsets.only(bottom: 12.h),
      child: Column(
        children: [
          for (final (i, (icon, label, value)) in rows.indexed)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
              decoration: BoxDecoration(
                border: i == rows.length - 1 ? null : Border(bottom: BorderSide(color: AppColor.line)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36.r,
                    height: 36.r,
                    decoration: BoxDecoration(color: AppColor.background, borderRadius: BorderRadius.circular(11.r)),
                    child: Center(child: AppIcon(icon, size: 18, color: AppColor.navyText)),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label, style: AppTextStyle.font12W400.copyWith(color: AppColor.muted)),
                        Text(value, style: AppTextStyle.font15W700),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

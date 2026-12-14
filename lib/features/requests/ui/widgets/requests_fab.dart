import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/features/requests/ui/widgets/new_request_sheet.dart';

/// `.fab`: role-aware action (new request / manual entry / safety request).
class RequestsFab extends StatelessWidget {
  final UserRole role;

  const RequestsFab({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final label = l.newRequest;
    return AppPressable(
      scale: 0.96,
      onTap: () => showAppSheet(context, (_) => NewRequestSheet(manual: role != UserRole.employee)),
      child: Container(
        height: 52.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: AppColor.red,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: AppShadow.redGlowSmall,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(AssetsManager.plus, size: 18, color: AppColor.white),
            SizedBox(width: 8.w),
            Text(label, style: AppTextStyle.font14_5W700.copyWith(color: AppColor.white)),
          ],
        ),
      ),
    );
  }
}

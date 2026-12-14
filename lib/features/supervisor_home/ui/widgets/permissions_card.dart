import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/status_chip.dart';

/// Owner-defined permissions (allowed = green, denied = grey).
class PermissionsCard extends StatelessWidget {
  const PermissionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final user = context.watch<SessionCubit>().state.user;
    // Owner-granted permission → feature label.
    final map = {
      'rental_workers:create': l.tileRental,
      'rental_attendance:create': l.tileStop,
      'safety:create': l.tileSafety,
      'attendance:create': l.tileManual,
      'overtime:create': l.tileExtras,
    };
    final allowed = [
      for (final e in map.entries)
        if (user?.can(e.key) ?? false) e.value,
    ];
    final denied = [
      for (final e in map.entries)
        if (!(user?.can(e.key) ?? false)) e.value,
    ];
    return AppCard(
      radius: 20,
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIcon(AssetsManager.lock, size: 18, color: AppColor.navyText),
              SizedBox(width: 10.w),
              Expanded(child: Text(l.permissionsBy, style: AppTextStyle.font14W700)),
            ],
          ),
          SizedBox(height: 10.h),
          Wrap(
            spacing: 6.w,
            runSpacing: 6.h,
            children: [
              for (final p in allowed) StatusChip(l.permAllowed(p), tone: ChipTone.green),
              for (final p in denied) StatusChip(l.permDenied(p)),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/features/punch/data/model/punch_site.dart';
import 'package:hr/l10n/app_localizations.dart';

/// `.checks`: the server's gate checks, 2 columns; failed ones in red.
class PunchChecks extends StatelessWidget {
  final List<PunchCheck> checks;

  const PunchChecks({super.key, required this.checks});

  /// Arabic: the server's own label; English: our label for the key.
  static String label(AppLocalizations l, PunchCheck c) {
    if ((VariablesCache.languageCode ?? 'ar') == 'ar' && c.label.isNotEmpty) return c.label;
    return switch (c.key) {
      'active' => l.chk_active,
      'shift' => l.chk_shift,
      'leave' => l.chk_leave,
      'workingDay' => l.chk_workingDay,
      'window' => l.chk_window,
      'range' => l.chk_range,
      'sequence' => l.chk_sequence,
      'device' => l.chk_device,
      'minimumStay' => l.chk_minimumStay,
      _ => c.label,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(2.w, 12.h, 2.w, 14.h),
      child: Wrap(
        runSpacing: 6.h,
        children: [
          for (final c in checks)
            FractionallySizedBox(
              widthFactor: 0.5,
              child: Row(
                children: [
                  AppIcon(
                    c.passed ? AssetsManager.check : AssetsManager.close,
                    size: 16,
                    color: c.passed ? AppColor.green : AppColor.red,
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      label(l, c),
                      maxLines: 2,
                      style: AppTextStyle.font12_5W400.copyWith(color: c.passed ? AppColor.ink2 : AppColor.red),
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

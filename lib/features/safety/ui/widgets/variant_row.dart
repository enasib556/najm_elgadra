import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/features/safety/data/model/safety_group.dart';

/// `.vrow`: size/type buttons of an open group; out-of-stock are disabled.
class VariantRow extends StatelessWidget {
  final SafetyGroup group;
  final ValueChanged<String> onPick;

  const VariantRow({super.key, required this.group, required this.onPick});

  String get _name => SafetyCatalog.label(group.name, VariablesCache.languageCode ?? 'ar');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 8.h),
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(color: AppColor.background, borderRadius: BorderRadius.circular(12.r)),
      child: Wrap(
        spacing: 6.w,
        runSpacing: 6.h,
        children: [
          SizedBox(
            width: double.infinity,
            child: Text(
              group.sized ? l.chooseSize(_name) : l.chooseKind(_name),
              style: AppTextStyle.font12W600.copyWith(color: AppColor.muted),
            ),
          ),
          for (var i = 0; i < group.variants!.length; i++)
            Opacity(
              opacity: 1,
              child: AppPressable(
                onTap: () => onPick('${group.name} ${group.variants![i]}'),
                child: Container(
                  constraints: BoxConstraints(minWidth: 44.w),
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                  decoration: BoxDecoration(
                    color: AppColor.card,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColor.line, width: 1.5),
                  ),
                  child: Text(group.variants![i], textAlign: TextAlign.center, style: AppTextStyle.font13W700),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/features/safety/data/model/safety_group.dart';

/// `.ichips`: item groups; navy when picked or open.
class ItemGroupChips extends StatelessWidget {
  final String person;
  final List<String> picks;
  final String? open;
  final ValueChanged<String> onTap;

  const ItemGroupChips({super.key, required this.person, required this.picks, this.open, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Wrap(
        spacing: 6.w,
        runSpacing: 6.h,
        children: [
          for (final g in SafetyCatalog.groups)
            Builder(
              builder: (_) {
                final on = picks.any(g.owns) || open == g.name;
                final name = SafetyCatalog.label(g.name, VariablesCache.languageCode ?? 'ar');
                final label = '$name${g.variants != null ? ' ▾' : ''}';
                return AppPressable(
                  onTap: () => onTap(g.name),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 7.h),
                    decoration: BoxDecoration(
                      color: on ? AppColor.navy : AppColor.background,
                      borderRadius: BorderRadius.circular(11.r),
                      border: Border.all(color: on ? AppColor.navy : AppColor.line, width: 1.5),
                    ),
                    child: Text(
                      label,
                      style: AppTextStyle.font12_5W600.copyWith(color: on ? AppColor.white : AppColor.ink2),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_pressable.dart';

/// `.filters`: horizontal scrolling pill filters; selected = navy.
class FilterBar extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  const FilterBar({super.key, required this.labels, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(bottom: 10.h),
        itemCount: labels.length,
        separatorBuilder: (_, _) => SizedBox(width: 6.w),
        itemBuilder: (_, i) {
          final on = i == selected;
          return AppPressable(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(horizontal: 13.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? AppColor.navy : AppColor.card,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: AppShadow.card,
              ),
              child: Text(
                labels[i],
                style: AppTextStyle.font12_5W600.copyWith(color: on ? AppColor.white : AppColor.ink2),
              ),
            ),
          );
        },
      ),
    );
  }
}

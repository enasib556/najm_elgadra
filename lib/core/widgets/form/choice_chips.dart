import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.rs`: wrap of single-choice chips; selected = navy fill.
class ChoiceChips extends StatelessWidget {
  final List<String> options;
  final int selected;
  final ValueChanged<int> onChanged;

  const ChoiceChips({super.key, required this.options, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 7.w,
      runSpacing: 7.h,
      children: [
        for (var i = 0; i < options.length; i++)
          GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 9.h),
              decoration: BoxDecoration(
                color: i == selected ? AppColor.navy : AppColor.card,
                borderRadius: BorderRadius.circular(12.r),
                border: i == selected ? null : Border.all(color: AppColor.line, width: 1.5),
              ),
              child: Text(
                options[i],
                style: AppTextStyle.font13W600.copyWith(color: i == selected ? AppColor.white : AppColor.ink2),
              ),
            ),
          ),
      ],
    );
  }
}

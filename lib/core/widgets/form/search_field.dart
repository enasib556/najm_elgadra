import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// `.search`: white field with a search icon and hairline ring.
class SearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;

  const SearchField({super.key, required this.hint, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColor.card,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColor.line, width: 1.5),
      ),
      child: Row(
        children: [
          AppIcon(AssetsManager.search, size: 18, color: AppColor.muted),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: AppTextStyle.font15W400,
              decoration: InputDecoration.collapsed(
                hintText: hint,
                hintStyle: AppTextStyle.font15W400.copyWith(color: AppColor.hint),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

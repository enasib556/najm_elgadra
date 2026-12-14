import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// `.cb`: 24x24 rounded checkbox that fills navy when checked.
class CheckMark extends StatelessWidget {
  final bool checked;

  const CheckMark({super.key, required this.checked});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24.r,
      height: 24.r,
      decoration: BoxDecoration(
        color: checked ? AppColor.navy : AppColor.card,
        borderRadius: BorderRadius.circular(8.r),
        border: checked ? null : Border.all(color: AppColor.checkboxLine, width: 2),
      ),
      child: AnimatedOpacity(
        opacity: checked ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        child: const Center(child: AppIcon(AssetsManager.check, size: 14, color: AppColor.white)),
      ),
    );
  }
}

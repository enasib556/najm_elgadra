import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/icon_square_button.dart';

/// `.top`: optional back button, title, trailing widget.
class ScreenTopBar extends StatelessWidget {
  final String title;
  final bool showBack;
  final Widget? trailing;
  final VoidCallback? onBack;

  const ScreenTopBar({super.key, required this.title, this.showBack = true, this.trailing, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 2.h, bottom: 16.h),
      child: Row(
        children: [
          if (showBack) ...[
            IconSquareButton(
              icon: AssetsManager.back,
              tooltip: context.l10n.back,
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
            ),
            SizedBox(width: 10.w),
          ],
          Expanded(child: Text(title, style: AppTextStyle.font20W700)),
          if (trailing != null) ...[SizedBox(width: 10.w), trailing!],
        ],
      ),
    );
  }
}

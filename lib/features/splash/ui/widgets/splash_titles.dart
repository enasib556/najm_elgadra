import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';

/// Brand name (delay 500 ms) and company line (delay 650 ms), 700 ms each.
class SplashTitles extends StatelessWidget {
  const SplashTitles({super.key});

  @override
  Widget build(BuildContext context) {
    const d = Duration(milliseconds: 700);
    return Column(
      children: [
        FadeUp(
          delay: const Duration(milliseconds: 500),
          duration: d,
          child: Text(
            context.l10n.splashBrand,
            style: AppTextStyle.font30W700.copyWith(color: AppColor.white, letterSpacing: 0.5),
          ),
        ),
        SizedBox(height: 4.h),
        FadeUp(
          delay: const Duration(milliseconds: 650),
          duration: d,
          child: Text(context.l10n.splashCompany, style: AppTextStyle.font15W400.copyWith(color: AppColor.onNavyMuted)),
        ),
      ],
    );
  }
}

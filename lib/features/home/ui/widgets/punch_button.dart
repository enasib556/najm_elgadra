import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/features/home/ui/widgets/punch_rings.dart';

/// `.pbtn`: 178 px radial button with pulsing rings; navy once punched in.
class PunchButton extends StatelessWidget {
  final bool punchedIn;
  final DateTime? checkInAt;
  final VoidCallback onTap;

  const PunchButton({super.key, required this.punchedIn, required this.onTap, this.checkInAt});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final size = 178.r;
    final colors = punchedIn
        ? [AppColor.punchNavyLight, AppColor.navy]
        : const [AppColor.punchRedLight, AppColor.punchRedDark];
    final glow = punchedIn ? AppColor.navy.withValues(alpha: .35) : AppColor.red.withValues(alpha: .4);
    return SizedBox.square(
      dimension: size + 40.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PunchRings(
            size: size + 28.r,
            color: punchedIn ? AppColor.navy.withValues(alpha: .3) : AppColor.red.withValues(alpha: .35),
          ),
          AppPressable(
            onTap: onTap,
            scale: 0.96,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(center: const Alignment(0, -0.3), radius: 0.8, colors: colors),
                boxShadow: [BoxShadow(color: glow, offset: const Offset(0, 14), blurRadius: 34)],
              ),
              padding: EdgeInsets.all(18.r),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppIcon(AssetsManager.fingerprint, size: 40, color: AppColor.white),
                    SizedBox(height: 6.h),
                    Text(
                      punchedIn ? l.punchOut : l.punchIn,
                      style: AppTextStyle.font17W700.copyWith(color: AppColor.white),
                    ),
                    Text(
                      punchedIn ? l.punchedInAt(Fmt.time(checkInAt)) : l.insidePunchWindow,
                      style: AppTextStyle.font12W500.copyWith(color: AppColor.white.withValues(alpha: 0.85)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

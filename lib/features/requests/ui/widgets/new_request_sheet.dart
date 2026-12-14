import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/list/link_tile.dart';

/// M14: bottom sheet listing request types.
class NewRequestSheet extends StatelessWidget {
  /// Engineers / supervisors also get "manual attendance for your team".
  final bool manual;

  const NewRequestSheet({super.key, this.manual = false});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    void open(String route) {
      context.pop();
      context.pushNamed(route);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.newRequest, style: AppTextStyle.font18W700),
        Padding(
          padding: EdgeInsets.only(top: 2.h, bottom: 12.h),
          child: Text(l.chooseRequestType, style: AppTextStyle.label),
        ),
        LinkTile(
          icon: AssetsManager.fingerprint,
          iconColor: AppColor.blue,
          iconBackground: AppColor.bluePale,
          title: l.reqCorrection,
          subtitle: l.reqCorrectionSub,
          onTap: () => open(Routes.correctionScreen),
        ),
        LinkTile(
          icon: AssetsManager.leave,
          iconColor: AppColor.amber,
          iconBackground: AppColor.amberPale,
          title: l.reqLeave,
          subtitle: l.reqLeaveSub,
          onTap: () => open(Routes.leaveScreen),
        ),
        LinkTile(
          icon: AssetsManager.chat,
          iconColor: AppColor.navyText,
          iconBackground: AppColor.greyPale,
          title: l.reqOther,
          subtitle: l.reqOtherSub,
          onTap: () => open(Routes.otherRequestScreen),
        ),
        if (manual)
          LinkTile(
            icon: AssetsManager.team,
            iconColor: AppColor.green,
            iconBackground: AppColor.greenPale,
            title: l.reqManualTile,
            subtitle: l.reqManualSub,
            onTap: () => open(Routes.manualScreen),
          ),
      ],
    );
  }
}

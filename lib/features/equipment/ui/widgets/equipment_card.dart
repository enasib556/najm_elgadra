import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/widgets/list/check_mark.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/equipment/data/model/equipment.dart';

/// `.eqc`: equipment on site (status + actions) or free (checkable).
class EquipmentCard extends StatelessWidget {
  final Equipment e;
  final bool selected;
  final VoidCallback? onSelect;
  final VoidCallback? onFault;
  final VoidCallback? onRelease;

  const EquipmentCard({super.key, required this.e, this.selected = false, this.onSelect, this.onFault, this.onRelease});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final onSite = e.site != null;
    final head = Row(
      children: [
        Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            color: onSite ? AppColor.bluePale : AppColor.greenPale,
            borderRadius: BorderRadius.circular(13.r),
          ),
          child: Center(child: AppIcon(AssetsManager.wrench, size: 20, color: onSite ? AppColor.blue : AppColor.green)),
        ),
        SizedBox(width: 11.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.name, style: AppTextStyle.font14W700),
              Text(onSite ? l.equipSince(e.code, e.from ?? '') : l.equipAvailable(e.code), style: AppTextStyle.label),
            ],
          ),
        ),
        if (onSite)
          StatusChip(e.down ? l.broken : l.working, tone: e.down ? ChipTone.red : ChipTone.green)
        else
          CheckMark(checked: selected),
      ],
    );
    return AppPressable(
      onTap: onSelect,
      scale: 0.98,
      child: AppCard(
        radius: 16,
        padding: EdgeInsets.all(12.r),
        margin: EdgeInsets.only(bottom: 8.h),
        selected: selected,
        child: !onSite
            ? head
            : Column(
                children: [
                  head,
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      _Action(e.down ? l.markFixed : l.reportFault, onFault, red: true),
                      SizedBox(width: 6.w),
                      _Action(l.releaseEquip, onRelease),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool red;

  const _Action(this.label, this.onTap, {this.red = false});

  @override
  Widget build(BuildContext context) => Expanded(
    child: AppPressable(
      onTap: onTap,
      child: Container(
        height: 36.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: red ? AppColor.redPale : AppColor.background,
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Text(label, style: AppTextStyle.font12_5W600.copyWith(color: red ? AppColor.red : AppColor.ink)),
      ),
    ),
  );
}

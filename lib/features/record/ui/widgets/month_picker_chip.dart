import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';

/// Month selector pill in the record top bar.
class MonthPickerChip extends StatelessWidget {
  final DateTime month;
  final ValueChanged<DateTime> onChanged;

  const MonthPickerChip({super.key, required this.month, required this.onChanged});

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final months = [for (var i = 0; i < 12; i++) DateTime(now.year, now.month - i)];
    final i = await pickOption(
      context,
      title: context.l10n.recordTitle,
      options: [for (final m in months) Fmt.monthYear(m)],
      selected: months.indexOf(month),
    );
    if (i != null) onChanged(months[i]);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: () => _pick(context), child: _chip());
  }

  Widget _chip() {
    return Container(
      height: 40.r,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColor.card,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: AppShadow.card,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(Fmt.monthYear(month), style: AppTextStyle.font13W600),
          SizedBox(width: 8.w),
          AppIcon(AssetsManager.chevronDown, size: 14, color: AppColor.ink),
        ],
      ),
    );
  }
}

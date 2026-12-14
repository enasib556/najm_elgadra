import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/app_pressable.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';

/// M33: pick one of the person's sites (searchable); pops with the project id.
class SiteSheet extends StatefulWidget {
  final String? current;

  const SiteSheet({super.key, this.current});

  @override
  State<SiteSheet> createState() => _SiteSheetState();
}

class _SiteSheetState extends State<SiteSheet> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final current = widget.current;
    final q = _q.trim().toLowerCase();
    final sites = (context.read<SessionCubit>().state.user?.projects ?? const [])
        .where((p) => q.isEmpty || p.label(context.lang).toLowerCase().contains(q) || p.name.contains(q))
        .toList();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Text(context.l10n.chooseSite, style: AppTextStyle.font18W700),
        ),
        SearchField(hint: context.l10n.searchSite, onChanged: (v) => setState(() => _q = v)),
        for (final p in sites)
          AppPressable(
            onTap: () => Navigator.of(context).pop(p.id),
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.all(14.r),
              decoration: BoxDecoration(
                color: AppColor.card,
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: AppShadow.card,
                border: p.id == current ? Border.all(color: AppColor.navy, width: 2) : null,
              ),
              child: Row(
                children: [
                  const AppIcon(AssetsManager.pin, size: 20, color: AppColor.red),
                  SizedBox(width: 10.w),
                  Expanded(child: Text(p.label(context.lang), style: AppTextStyle.font14_5W600)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

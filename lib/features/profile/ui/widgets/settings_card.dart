import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/settings_cubit/settings_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/list/app_toggle.dart';

/// Language (ar / en) and dark mode switches.
class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<SettingsCubit>();
    final s = context.watch<SettingsCubit>().state;
    final en = s.locale.languageCode == 'en';
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      margin: EdgeInsets.only(bottom: 12.h),
      child: Column(
        children: [
          _Row(
            label: l.languageLabel,
            onTap: () => cubit.setLanguage(en ? 'ar' : 'en'),
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(color: AppColor.background, borderRadius: BorderRadius.circular(10.r)),
              child: Text(en ? 'العربية' : 'English', style: AppTextStyle.font13W700),
            ),
          ),
          Divider(height: 1, color: AppColor.line),
          _Row(
            label: l.darkMode,
            onTap: () => cubit.setDark(!s.dark),
            trailing: AppToggle(value: s.dark, onTap: () => cubit.setDark(!s.dark)),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final Widget trailing;
  final VoidCallback onTap;

  const _Row({required this.label, required this.trailing, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            Expanded(child: Text(label, style: AppTextStyle.font15W700)),
            trailing,
          ],
        ),
      ),
    );
  }
}

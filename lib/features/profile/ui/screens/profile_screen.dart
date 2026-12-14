import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/list/link_tile.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/profile/logic/profile_cubit.dart';
import 'package:hr/features/profile/ui/widgets/extras_card.dart';
import 'package:hr/features/profile/ui/widgets/profile_avatar.dart';
import 'package:hr/features/profile/ui/widgets/profile_info_rows.dart';
import 'package:hr/features/profile/ui/widgets/settings_card.dart';
import 'package:hr/nav/sign_out.dart';

/// M19: read-only profile, settings, custody / documents, sites, logout.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => getIt<ProfileCubit>()..loadExtras(), child: const _ProfileView());
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final user = context.select((SessionCubit c) => c.state.user);
    final extras = context.select((ProfileCubit c) => c.state.extras);
    if (user == null) return const SizedBox.shrink();
    return ScreenBody(
      bottom: 110,
      onRefresh: () async {
        await context.read<SessionCubit>().refresh();
        if (context.mounted) await context.read<ProfileCubit>().loadExtras();
      },
      children: [
        FadeUp(
          child: Column(
            children: [
              SizedBox(height: 6.h),
              ProfileAvatar(user: user),
              SizedBox(height: 10.h),
              Text(user.displayName(context.lang), style: AppTextStyle.font20W700, textAlign: TextAlign.center),
              SizedBox(height: 8.h),
              StatusChip(l.activeStatus, tone: ChipTone.green),
              SizedBox(height: 18.h),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 4.h, bottom: 14.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(AssetsManager.lock, size: 14, color: AppColor.muted),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(l.readOnlyNote, style: AppTextStyle.font11_5W400.copyWith(color: AppColor.muted)),
              ),
            ],
          ),
        ),
        ProfileInfoRows(user: user),
        const SettingsCard(),
        ExtrasCard(extras: extras),
        LinkTile(
          icon: AssetsManager.pin,
          iconColor: AppColor.red,
          iconBackground: AppColor.redPale,
          title: l.mySites,
          subtitle: l.mySitesSub(user.projects.length),
          onTap: () => context.pushNamed(Routes.sitesScreen),
        ),
        CustomButton(
          label: l.logout,
          variant: ButtonVariant.ghost,
          textColor: AppColor.red,
          onPressed: () => signOut(context),
        ),
      ],
    );
  }
}

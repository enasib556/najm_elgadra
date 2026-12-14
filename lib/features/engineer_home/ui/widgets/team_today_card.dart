import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/list/initials_avatar.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// `.teamc`: today's team avatars + "edit team" link.
class TeamTodayCard extends StatelessWidget {
  const TeamTodayCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = VariablesCache.languageCode ?? 'ar';
    final projects = context.watch<SessionCubit>().state.user?.projects ?? const [];
    final site = projects.isEmpty ? '' : projects.first.label(lang);
    return BlocBuilder<TeamCubit, TeamState>(
      bloc: getIt<TeamCubit>()..ensure(),
      builder: (context, t) => AppCard(
        radius: 20,
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.teamToday, style: AppTextStyle.font15W700),
                      Text(l.teamTodaySub(t.mine.length, site), style: AppTextStyle.label),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => context.pushNamed(Routes.teamScreen),
                  child: Text(l.viewAll, style: AppTextStyle.font12_5W600.copyWith(color: AppColor.red)),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                for (final e in t.mine.take(12)) InitialsAvatar(e.initials, size: 38, radius: 12, fontSize: 13),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

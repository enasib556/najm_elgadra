import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';
import 'package:hr/features/home/ui/widgets/home_header.dart';
import 'package:hr/features/home/ui/widgets/role_punch_card.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';
import 'package:hr/core/widgets/layout/section_title.dart';
import 'package:hr/features/engineer_home/ui/widgets/engineer_actions.dart';
import 'package:hr/features/engineer_home/ui/widgets/team_today_card.dart';

/// M24 — Site engineer home.
class EngineerHomeScreen extends StatelessWidget {
  const EngineerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<HomeCubit>();
    final role = context.select((SessionCubit c) => c.state.user?.jobTitle) ?? '';
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, s) => ScreenBody(
        bottom: 110,
        onRefresh: () async {
          await Future.wait([cubit.load(), getIt<TeamCubit>().load()]);
        },
        children: [
          HomeHeader(home: s, caption: role, gradient: AppGradient.avatarRed),
          RolePunchCard(s: s),
          SizedBox(height: 12.h),
          const TeamTodayCard(),
          SectionTitle(l.quickActions),
          const EngineerActions(),
        ],
      ),
    );
  }
}

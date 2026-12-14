import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';
import 'package:hr/features/home/ui/widgets/home_header.dart';
import 'package:hr/features/home/ui/widgets/role_punch_card.dart';
import 'package:hr/core/widgets/layout/section_title.dart';
import 'package:hr/features/supervisor_home/ui/widgets/permissions_card.dart';
import 'package:hr/features/supervisor_home/ui/widgets/supervisor_actions.dart';

/// M47 — Labor supervisor home.
class SupervisorHomeScreen extends StatelessWidget {
  const SupervisorHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<HomeCubit>();
    final role = context.select((SessionCubit c) => c.state.user?.jobTitle) ?? '';
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, s) => ScreenBody(
        bottom: 110,
        onRefresh: cubit.load,
        children: [
          HomeHeader(home: s, caption: role),
          RolePunchCard(s: s),
          SizedBox(height: 12.h),
          const PermissionsCard(),
          SectionTitle(l.availableActions),
          const SupervisorActions(),
        ],
      ),
    );
  }
}

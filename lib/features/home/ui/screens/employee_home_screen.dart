import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/section_title.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';
import 'package:hr/features/home/ui/widgets/employee_services.dart';
import 'package:hr/features/home/ui/widgets/home_header.dart';
import 'package:hr/features/home/ui/widgets/punch_button.dart';
import 'package:hr/features/home/ui/widgets/punch_clock_line.dart';
import 'package:hr/features/home/ui/widgets/shift_card.dart';
import 'package:hr/features/home/ui/widgets/week_strip.dart';

/// M05 — Employee home (`me/home` + `me/schedule` + latest circular).
class EmployeeHomeScreen extends StatelessWidget {
  const EmployeeHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<HomeCubit>();
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, s) {
        final home = s.home;
        return ScreenBody(
          bottom: 110,
          onRefresh: cubit.load,
          children: [
            HomeHeader(home: s),
            AsyncView(
              loading: s.loading,
              error: s.error,
              empty: home == null,
              onRetry: cubit.load,
              builder: (_) => Column(
                children: [
                  FadeUp(
                    child: ShiftCard(shift: home!.shift, today: home.today, project: home.punch.project),
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: PunchButton(
                      punchedIn: home.punch.checkedIn,
                      checkInAt: home.punch.checkInAt,
                      onTap: () => context.pushNamed(Routes.punchScreen),
                    ),
                  ),
                  PunchClockLine(home: home),
                ],
              ),
            ),
            if (s.week != null) ...[
              SectionTitle(
                l.thisWeek,
                action: l.myScheduleLink,
                onAction: () => context.pushNamed(Routes.scheduleScreen),
              ),
              WeekStrip(days: s.week!.days, punchedIn: home?.punch.checkedIn ?? false),
            ],
            SectionTitle(l.services),
            const EmployeeServices(),
          ],
        );
      },
    );
  }
}

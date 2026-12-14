import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/layout/section_title.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/schedule/logic/schedule_cubit.dart';
import 'package:hr/features/schedule/ui/widgets/punch_rules.dart';
import 'package:hr/features/schedule/ui/widgets/schedule_day_row.dart';
import 'package:hr/features/schedule/ui/widgets/schedule_header.dart';

/// M11: weekly schedule (`me/schedule`) with staggered day rows.
class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => getIt<ScheduleCubit>()..load(), child: const _ScheduleView());
  }
}

class _ScheduleView extends StatelessWidget {
  const _ScheduleView();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = context.watch<ScheduleCubit>().state;
    final user = context.select((SessionCubit c) => c.state.user);
    final week = s.week;
    return Scaffold(
      body: ScreenBody(
        onRefresh: context.read<ScheduleCubit>().load,
        children: [
          ScreenTopBar(
            title: l.scheduleTitle,
            trailing: StatusChip(l.weeklyRecurring, tone: ChipTone.blue),
          ),
          AsyncView(
            loading: s.loading,
            error: s.error,
            empty: week == null,
            onRetry: context.read<ScheduleCubit>().load,
            builder: (_) => Column(
              children: [
                ScheduleHeader(week: week!),
                for (var i = 0; i < week.days.length; i++)
                  FadeUp(
                    delay: Duration(milliseconds: i * 60),
                    child: ScheduleDayRow(day: week.days[i], axis: week.axis),
                  ),
                SectionTitle(l.punchRules),
                PunchRules(
                  start: week.firstShift?.start,
                  grace: user?.graceMinutes ?? 0,
                  windowHours: user?.punchWindowHours ?? 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

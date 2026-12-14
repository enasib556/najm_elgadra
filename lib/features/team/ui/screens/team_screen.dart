import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/attendance_chip.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/widgets/form/segmented_tabs.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/list/person_tile.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/team/logic/team_cubit/employee_filter_cubit.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// M25 — my team: today's attendance, and tap to add / remove "with me".
class TeamScreen extends StatelessWidget {
  final bool embedded;

  const TeamScreen({super.key, required this.embedded});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = VariablesCache.languageCode ?? 'ar';
    final cubit = context.read<TeamCubit>();
    final s = context.watch<TeamCubit>().state;
    final f = context.watch<EmployeeFilterCubit>().state;
    final list = (f.all ? s.all : s.mine).where((e) => e.matches(f.query)).toList();
    final body = ScreenBody(
      bottom: embedded ? 110 : 30,
      onRefresh: cubit.load,
      children: [
        ScreenTopBar(
          title: l.teamTitle,
          showBack: !embedded,
          trailing: StatusChip(l.teamCount(s.mine.length), tone: ChipTone.green),
        ),
        InfoNote(l.teamNote),
        SearchField(hint: l.searchHint, onChanged: context.read<EmployeeFilterCubit>().search),
        SegmentedTabs(
          labels: [l.segWithMe, l.segAllEmployees],
          selected: f.all ? 1 : 0,
          onChanged: (i) => context.read<EmployeeFilterCubit>().showAll(i == 1),
        ),
        SizedBox(height: 10.h),
        AsyncView(
          loading: s.loading,
          error: s.error,
          empty: list.isEmpty,
          onRetry: cubit.load,
          builder: (_) => Column(
            children: [
              for (final (i, e) in list.indexed)
                FadeUp(
                  key: ValueKey(e.code),
                  delay: Duration(milliseconds: 35 * i.clamp(0, 10)),
                  child: PersonTile(
                    initials: e.initials,
                    name: e.displayName(lang),
                    subtitle: '${e.code} • ${e.job}',
                    selected: s.myCodes.contains(e.code),
                    onTap: () => cubit.toggle(e.code),
                    // "With me" sits beside the attendance state so the pick is obvious.
                    trailing: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (s.myCodes.contains(e.code)) ...[
                          StatusChip(l.withMeToggle, tone: ChipTone.green),
                          SizedBox(height: 4.h),
                        ],
                        AttendanceChip(e.today),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (s.dirty)
          CustomButton(
            label: l.saveTeam,
            onPressed: () async {
              final (:error, :dropped) = await cubit.save();
              if (!context.mounted) return;
              final saved = l.teamSaved(cubit.state.myCodes.length);
              final msg = error ?? (dropped > 0 ? '${l.teamDroppedOffSite(dropped)}\n$saved' : saved);
              AppToast.show(context, msg, success: error == null);
            },
          ),
      ],
    );
    return embedded ? body : Scaffold(body: body);
  }
}

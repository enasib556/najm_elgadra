import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/form/segmented_tabs.dart';
import 'package:hr/core/widgets/list/check_mark.dart';
import 'package:hr/core/widgets/list/person_tile.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_cubit.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_state.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// Step 1: who the request is for (team / all / rental labor).
class SafetyPeopleStep extends StatelessWidget {
  final SafetyState state;

  const SafetyPeopleStep({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<SafetyCubit>();
    final team = context.watch<TeamCubit>().state;
    final q = context.watch<SearchCubit>();
    final people = switch (state.mode) {
      0 => team.mine,
      1 => team.all,
      _ => const [],
    }.where((e) => q.hit([e.name, e.nameEn, e.code, e.job]));
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Text(l.forWhom, style: AppTextStyle.font16W700),
        SizedBox(height: 2.h),
        Text(l.forWhomSub, style: AppTextStyle.label),
        SizedBox(height: 10.h),
        SegmentedTabs(
          labels: [l.teamTitle, l.segAllEmployees, l.segRentalLabor],
          selected: state.mode,
          onChanged: cubit.setMode,
        ),
        SizedBox(height: 10.h),
        SearchField(hint: l.searchHint, onChanged: q.set),
        if (state.mode == 2)
          AsyncView(
            loading: state.rental == null,
            error: state.rentalError,
            empty: state.rental?.isEmpty ?? true,
            onRetry: () => cubit.setMode(2),
            builder: (_) => Column(
              children: [
                for (final w in state.rental!.where((w) => q.hit([w.name, w.job])))
                  Builder(
                    builder: (_) {
                      final code = '${SafetyState.rentalPrefix}${w.id}';
                      return PersonTile(
                        initials: w.initials,
                        name: w.name,
                        subtitle: w.job,
                        avatarGradient: AppGradient.avatarRental,
                        selected: state.selected.contains(code),
                        trailing: CheckMark(checked: state.selected.contains(code)),
                        onTap: () => cubit.toggle(code),
                      );
                    },
                  ),
              ],
            ),
          ),
        for (final e in people)
          PersonTile(
            initials: e.initials,
            name: e.displayName(context.lang),
            subtitle: '${e.code} • ${e.job}',
            selected: state.selected.contains(e.code),
            trailing: CheckMark(checked: state.selected.contains(e.code)),
            onTap: () => cubit.toggle(e.code),
          ),
      ],
    );
  }
}

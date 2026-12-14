import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/list/check_mark.dart';
import 'package:hr/core/widgets/list/person_tile.dart';
import 'package:hr/core/widgets/list/qty_stepper.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_cubit.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_state.dart';
import 'package:hr/features/team/data/model/employee.dart';

/// Employee row: hours stepper in "hours" mode, else a "my team" chip.
class ExtrasEmployeeTile extends StatelessWidget {
  final Employee e;
  final ExtrasState state;
  final bool inTeam;

  const ExtrasEmployeeTile({super.key, required this.e, required this.state, required this.inTeam});

  String _fmt(double h) => h == h.roundToDouble() ? '${h.toInt()}' : '$h';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<ExtrasCubit>();
    final on = state.selected.contains(e.code);
    return PersonTile(
      initials: e.initials,
      name: e.name,
      subtitle: '${e.code} • ${e.job}',
      selected: on,
      onTap: () => cubit.toggle(e.code),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (state.mode == 2 && on)
            QtyStepper(
              value: l.hoursValue(_fmt(state.hoursOf(e.code))),
              onPlus: () => cubit.stepHours(e.code, 1),
              onMinus: () => cubit.stepHours(e.code, -1),
            )
          else if (inTeam)
            StatusChip(l.teamTitle, tone: ChipTone.green),
          SizedBox(width: 8.w),
          CheckMark(checked: on),
        ],
      ),
    );
  }
}

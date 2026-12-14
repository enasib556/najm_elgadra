import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/widgets/form/segmented_tabs.dart';
import 'package:hr/core/widgets/list/check_mark.dart';
import 'package:hr/core/widgets/list/person_tile.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/widgets/feedback/loading_spinner.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';
import 'package:hr/features/team/logic/team_cubit/employee_filter_cubit.dart';
import 'package:hr/features/team/ui/widgets/selected_chips.dart';

/// Team/all segment, search, selected chips and a checkable employee list.
/// Needs an [EmployeeFilterCubit] above it.
class EmployeePicker extends StatelessWidget {
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  /// When set, a "select all / clear" link acts on the visible list.
  final void Function(Set<String> codes, bool select)? onSelectAll;

  const EmployeePicker({super.key, required this.selected, required this.onToggle, this.onSelectAll});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final f = context.watch<EmployeeFilterCubit>().state;
    final t = context.watch<TeamCubit>().state;
    final lang = VariablesCache.languageCode ?? 'ar';
    final list = (f.all ? t.all : t.mine).where((e) => e.matches(f.query)).toList();
    final codes = {for (final e in list) e.code};
    final allOn = codes.isNotEmpty && selected.containsAll(codes);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedTabs(
          labels: [l.segMyTeam(t.mine.length), l.segAllEmployees],
          selected: f.all ? 1 : 0,
          onChanged: (i) => context.read<EmployeeFilterCubit>().showAll(i == 1),
        ),
        SizedBox(height: 10.h),
        SearchField(hint: l.searchHint, onChanged: context.read<EmployeeFilterCubit>().search),
        SelectedChips(codes: selected),
        if (onSelectAll != null && codes.isNotEmpty)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => onSelectAll!(codes, !allOn),
              child: Text(allOn ? l.clearSelection : l.selectAll, style: AppTextStyle.font13W700),
            ),
          ),
        if (t.loading && t.empty) const Center(child: LoadingSpinner(size: 26)),
        for (final e in list)
          PersonTile(
            initials: e.initials,
            name: e.displayName(lang),
            subtitle: '${e.code} • ${e.job}',
            selected: selected.contains(e.code),
            trailing: CheckMark(checked: selected.contains(e.code)),
            onTap: () => onToggle(e.code),
          ),
      ],
    );
  }
}

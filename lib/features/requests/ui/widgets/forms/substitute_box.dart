import 'package:flutter/material.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/features/team/data/model/employee.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// Optional substitute employee, chosen from colleagues on the same sites.
class SubstituteBox extends StatelessWidget {
  final Employee? value;
  final ValueChanged<Employee> onChanged;

  const SubstituteBox({super.key, required this.value, required this.onChanged});

  Future<void> _pick(BuildContext context) async {
    final l = context.l10n;
    final team = getIt<TeamCubit>();
    await team.ensure();
    if (!context.mounted) return;
    final list = team.state.all;
    if (list.isEmpty) return AppToast.show(context, l.noEmployees);
    final i = await pickOption(
      context,
      title: l.substitute,
      options: [for (final e in list) '${e.displayName(context.lang)} • ${e.code}'],
      selected: list.indexWhere((e) => e.id == value?.id),
    );
    if (i != null) onChanged(list[i]);
  }

  @override
  Widget build(BuildContext context) {
    return SelectBox(
      text: value?.displayName(context.lang) ?? context.l10n.chooseEmployee,
      placeholder: value == null,
      onTap: () => _pick(context),
    );
  }
}

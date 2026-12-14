import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_cubit.dart';
import 'package:hr/features/team/ui/widgets/employee_picker.dart';

/// Step 1: choose employees (none preselected; "select all" available).
class ManualEmployeesStep extends StatelessWidget {
  final Set<String> selected;

  const ManualEmployeesStep({super.key, required this.selected});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Text(l.chooseEmployees, style: AppTextStyle.font16W700),
        SizedBox(height: 4.h),
        Text(l.chooseEmployeesSub, style: AppTextStyle.label),
        SizedBox(height: 10.h),
        EmployeePicker(
          selected: selected,
          onToggle: context.read<ManualCubit>().toggle,
          onSelectAll: context.read<ManualCubit>().selectAll,
        ),
      ],
    );
  }
}

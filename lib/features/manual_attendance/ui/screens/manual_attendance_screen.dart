import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/wizard/wizard_scaffold.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_cubit.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_state.dart';
import 'package:hr/features/manual_attendance/ui/widgets/manual_details_step.dart';
import 'package:hr/features/manual_attendance/ui/widgets/manual_employees_step.dart';
import 'package:hr/features/manual_attendance/ui/widgets/manual_photo_step.dart';
import 'package:hr/features/manual_attendance/ui/widgets/manual_review_step.dart';
import 'package:hr/features/manual_attendance/ui/widgets/submit_manual.dart';

/// M26–M31: manual attendance wizard (employees → details → photo → review).
class ManualAttendanceScreen extends StatelessWidget {
  const ManualAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return BlocBuilder<ManualCubit, ManualState>(
      builder: (context, s) {
        final cubit = context.read<ManualCubit>();
        final last = s.step == ManualCubit.total;
        return WizardScaffold(
          title: l.tileManual,
          step: s.step,
          total: ManualCubit.total,
          forward: s.forward,
          nextLabel: last ? l.sendForApproval : l.next,
          onBack: cubit.back,
          onNext: !s.canNext
              ? null
              : last
              ? () => submitManual(context)
              : cubit.next,
          body: switch (s.step) {
            1 => ManualEmployeesStep(selected: s.selected),
            2 => ManualDetailsStep(state: s),
            3 => ManualPhotoStep(state: s),
            _ => ManualReviewStep(state: s),
          },
        );
      },
    );
  }
}

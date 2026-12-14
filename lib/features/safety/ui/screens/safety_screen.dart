import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/wizard/wizard_scaffold.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_cubit.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_state.dart';
import 'package:hr/features/safety/ui/widgets/safety_items_step.dart';
import 'package:hr/features/safety/ui/widgets/safety_people_step.dart';
import 'package:hr/features/safety/ui/widgets/safety_review_step.dart';
import 'package:hr/features/safety/ui/widgets/submit_safety.dart';

/// M41–M44: safety gear request wizard.
class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return BlocBuilder<SafetyCubit, SafetyState>(
      builder: (context, s) {
        final cubit = context.read<SafetyCubit>();
        final label = switch (s.step) {
          1 => l.nextWithCount(s.selected.length),
          2 => s.allPicked ? l.reviewRequest : l.pickItemEach,
          _ => l.sendToOwner,
        };
        return WizardScaffold(
          title: l.tileSafety,
          step: s.step,
          total: SafetyCubit.total,
          forward: s.forward,
          nextLabel: label,
          onBack: cubit.back,
          onNext: !s.canNext
              ? null
              : s.step == SafetyCubit.total
              ? () => submitSafety(context)
              : cubit.next,
          body: switch (s.step) {
            1 => SafetyPeopleStep(state: s),
            2 => SafetyItemsStep(state: s),
            _ => SafetyReviewStep(state: s),
          },
        );
      },
    );
  }
}

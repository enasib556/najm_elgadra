import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/success/show_success.dart';
import 'package:hr/core/widgets/success/success_data.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/features/safety/data/safety_repo.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_cubit.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// M44: sends the safety request → My requests.
Future<void> submitSafety(BuildContext context) async {
  final l = context.l10n;
  final nav = Navigator.of(context);
  final cubit = context.read<SafetyCubit>();
  final count = cubit.state.selected.length;
  final r = await cubit.submit();
  if (!context.mounted) return;
  final sent = r.when<SafetySent?>(
    success: (c) => c,
    failure: (f) {
      AppToast.show(context, f.getAllError());
      return null;
    },
  );
  if (sent == null) return;
  final code = sent.code;
  final warnings = sent.warnings;
  getIt<RequestsCubit>().load(fresh: code);
  await showSuccess(
    context,
    SuccessData(
      badge: SuccessBadge.clock,
      badgeColor: AppColor.amber,
      title: l.safetySent,
      subtitle: warnings.isEmpty
          ? l.safetySentSub
          : [l.safetySentSub, '', l.safetyWarnings, for (final w in warnings) '• $w'].join('\n'),
      rows: [
        if (code.isNotEmpty) SuccessRow(l.requestNumber, code),
        SuccessRow(l.waitingFor, l.stepOwner),
        SuccessRow(l.employeesLabel, '$count'),
      ],
      buttonLabel: l.followInRequests,
    ),
  );
  if (nav.mounted) goToTab(nav.context, NavTab.requests);
}

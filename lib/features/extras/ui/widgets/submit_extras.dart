import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/success/show_success.dart';
import 'package:hr/core/widgets/success/success_data.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_cubit.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// M36: sends the extras; success overlay → My requests.
Future<void> submitExtras(BuildContext context, {required String kind, required String site}) async {
  final l = context.l10n;
  final nav = Navigator.of(context);
  final cubit = context.read<ExtrasCubit>();
  final count = cubit.state.selected.length;
  final r = await cubit.submit();
  if (!context.mounted) return;
  final code = r.when<String?>(
    success: (c) => c,
    failure: (f) {
      AppToast.show(context, f.getAllError());
      return null;
    },
  );
  if (code == null) return;
  getIt<RequestsCubit>().load(fresh: code);
  await showSuccess(
    context,
    SuccessData(
      badge: SuccessBadge.clock,
      badgeColor: AppColor.amber,
      title: l.extrasSent,
      subtitle: l.extrasSentSub(kind, site),
      rows: [
        if (code.isNotEmpty) SuccessRow(l.requestNumber, code),
        SuccessRow(l.waitingFor, l.stepProjectManager),
        SuccessRow(l.employeesLabel, '$count'),
      ],
      buttonLabel: l.followInRequests,
    ),
  );
  if (nav.mounted) goToTab(nav.context, NavTab.requests);
}

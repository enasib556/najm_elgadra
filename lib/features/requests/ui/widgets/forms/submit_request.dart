import 'package:flutter/material.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/success/show_success.dart';
import 'package:hr/core/widgets/success/success_data.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// Sends a request form. On success: amber "request sent" overlay, then
/// "My requests" with the new request ringed. Returns false on failure.
Future<bool> submitRequest(
  BuildContext context, {
  required Future<ApiResult<String>> Function(RequestsRepo repo) send,
  required String typeLabel,
}) async {
  final l = context.l10n;
  final nav = Navigator.of(context);
  final cubit = getIt<RequestsCubit>();
  final r = await send(cubit.repo);
  if (!context.mounted) return false;
  final code = r.when<String?>(
    success: (c) => c,
    failure: (f) {
      AppToast.show(context, f.getAllError());
      return null;
    },
  );
  if (code == null) return false;
  cubit.load(fresh: code);
  await showSuccess(
    context,
    SuccessData(
      badge: SuccessBadge.clock,
      badgeColor: AppColor.amber,
      title: l.requestSentTitle,
      subtitle: l.reqSentSub,
      rows: [if (code.isNotEmpty) SuccessRow(l.requestNumber, code), SuccessRow(l.requestType, typeLabel)],
      buttonLabel: l.followInRequests,
    ),
  );
  if (nav.mounted) goToTab(nav.context, NavTab.requests);
  return true;
}

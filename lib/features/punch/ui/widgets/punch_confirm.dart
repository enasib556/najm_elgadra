import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/success/show_success.dart';
import 'package:hr/core/widgets/success/success_data.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_cubit.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';
import 'package:hr/features/punch/ui/widgets/punch_out_sheet.dart';
import 'package:hr/nav/go_to_tab.dart';
import 'package:hr/nav/nav_tab.dart';

/// Clock-out is confirmed first. Opens the front camera, then sends the punch with the selfie.
Future<void> submitPunch(BuildContext context) async {
  final cubit = context.read<PunchCubit>();
  if (cubit.state.isOut) {
    final sure = await confirmPunchOut(context, getIt<HomeCubit>().state.home?.punch.checkInAt);
    if (!sure || !context.mounted) return;
  }
  final shot = await CameraService.takeSelfie(context);
  if (shot == null) {
    if (context.mounted) AppToast.show(context, context.l10n.selfieNeeded);
    return;
  }
  await cubit.punch(await CameraService.dataUrl(shot));
}

/// Success overlay with the server's time and status, then back home.
Future<void> showPunchDone(BuildContext context, PunchState s) async {
  final l = context.l10n;
  final r = s.result!;
  final nav = Navigator.of(context);
  final status = s.isOut
      ? l.workedTotal(Fmt.minutes(r.workedMinutes))
      : (r.lateMinutes > 0 ? l.lateStatus(Fmt.minutes(r.lateMinutes)) : l.onTimeStatus);
  getIt<HomeCubit>().load();
  await showSuccess(
    context,
    SuccessData(
      badge: SuccessBadge.check,
      badgeColor: AppColor.green,
      title: s.isOut ? l.punchedOutTitle : l.punchedInTitle,
      bigText: Fmt.time(r.at ?? DateTime.now()),
      rows: [
        SuccessRow(l.siteLabel, r.project ?? s.ctx?.projectName ?? '—'),
        SuccessRow(l.statusLabel, status, valueColor: r.lateMinutes > 0 && !s.isOut ? AppColor.yellow : AppColor.mint),
        SuccessRow(l.dayLabel, Fmt.dayDate(r.at ?? DateTime.now())),
      ],
      buttonLabel: l.done,
      confetti: true,
    ),
  );
  if (!nav.mounted) return;
  goToTab(nav.context, NavTab.home);
  AppToast.show(nav.context, r.message.isEmpty ? l.punchVisibleToast : r.message, success: true);
}

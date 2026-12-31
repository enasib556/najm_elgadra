import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/services/location_service.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/feedback/loading_spinner.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';

/// `.loc`: tints green/red (400 ms) once the gate answered.
class LocationStatusRow extends StatelessWidget {
  final PunchState state;
  final String distance;

  const LocationStatusRow({super.key, required this.state, required this.distance});

  String _failure(BuildContext context) {
    final l = context.l10n;
    if (state.message != null) return state.message!;
    return switch (state.failure) {
      LocationFailure.serviceDisabled => l.locationServiceOff,
      LocationFailure.denied => l.locationDenied,
      LocationFailure.deniedForever => l.locationDeniedForever,
      LocationFailure.mocked => l.locationMocked,
      _ => l.locationTimeout,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = state.status;
    final ctx = state.ctx;
    final site = ctx?.projectName ?? '';
    final wait = state.wait;
    final range = l.metersShort((ctx?.radius ?? 0).round());
    final (title, sub) = switch (s) {
      PunchStatus.locating => (l.locating, l.locatingHint),
      PunchStatus.checking => (l.locating, l.checkingGate),
      PunchStatus.ready || PunchStatus.submitting || PunchStatus.done => (l.insideSite(site), l.autoPickedSite),
      PunchStatus.outside => (l.outsideSites, state.message ?? l.siteRangeLine(site, range)),
      PunchStatus.blocked when wait != null => (l.punchOutAt(Fmt.time(wait.allowedAt)), ''),
      PunchStatus.blocked => (l.blockedTitle, state.message ?? ''),
      PunchStatus.error => (l.locationErrorTitle, _failure(context)),
    };
    final ok = s == PunchStatus.ready || s == PunchStatus.submitting || s == PunchStatus.done;
    final bad = s == PunchStatus.outside || s == PunchStatus.blocked || s == PunchStatus.error;
    final tint = ok ? AppColor.green : (bad ? AppColor.red : null);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: ok ? AppColor.greenPale : (bad ? AppColor.redPale : AppColor.background),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(color: tint ?? AppColor.card, borderRadius: BorderRadius.circular(13.r)),
            child: Center(
              child: tint == null
                  ? const LoadingSpinner()
                  : AppIcon(ok ? AssetsManager.check : AssetsManager.close, size: 22, color: AppColor.white),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyle.font14_5W700),
                if (sub.isNotEmpty) Text(sub, maxLines: 3, overflow: TextOverflow.ellipsis, style: AppTextStyle.label),
              ],
            ),
          ),
          if (distance.isNotEmpty) ...[SizedBox(width: 8.w), Text(distance, style: AppTextStyle.label)],
        ],
      ),
    );
  }
}

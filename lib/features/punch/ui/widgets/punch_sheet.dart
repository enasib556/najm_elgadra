import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/services/location_service.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_cubit.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';
import 'package:hr/features/punch/ui/widgets/location_status_row.dart';
import 'package:hr/features/punch/ui/widgets/punch_checks.dart';
import 'package:hr/features/punch/ui/widgets/punch_confirm.dart';

/// `.psheet`: location status, eligibility checks and punch actions.
class PunchSheet extends StatelessWidget {
  final PunchState state;
  final Animation<double> motion;

  const PunchSheet({super.key, required this.state, required this.motion});

  /// Server distance, counted up with the marker animation.
  String _distance(BuildContext context) {
    final l = context.l10n;
    final d = state.ctx?.distance;
    if (d == null) return '';
    final v = d * Curves.easeOutCubic.transform(motion.value);
    return v >= 1000 ? l.kmShort((v / 1000).toStringAsFixed(1)) : l.metersShort(v.round());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<PunchCubit>();
    final s = state.status;
    final settings = state.failure == LocationFailure.deniedForever || state.failure == LocationFailure.serviceDisabled;
    final retry = s == PunchStatus.error || s == PunchStatus.outside || s == PunchStatus.blocked;
    return Container(
      padding: EdgeInsets.fromLTRB(18.w, 10.h, 18.w, 22.h + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: AppColor.card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
        boxShadow: AppShadow.sheet,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 5.h,
            margin: EdgeInsets.only(bottom: 14.h),
            decoration: BoxDecoration(color: AppColor.grab, borderRadius: BorderRadius.circular(3.r)),
          ),
          AnimatedBuilder(
            animation: motion,
            builder: (context, _) => LocationStatusRow(state: state, distance: _distance(context)),
          ),
          if (state.ctx != null) PunchChecks(checks: state.ctx!.checks) else SizedBox(height: 14.h),
          if (state.needsDevice) ...[
            Text(
              l.deviceAutoRequested,
              textAlign: TextAlign.center,
              style: AppTextStyle.font12_5W600.copyWith(color: AppColor.muted),
            ),
            SizedBox(height: 10.h),
          ],
          if (s == PunchStatus.error && settings)
            CustomButton(label: l.openSettings, onPressed: cubit.openSettings)
          else
            CustomButton(
              label: state.isOut ? l.punchOut : l.punchIn,
              variant: ButtonVariant.red,
              loading: s == PunchStatus.submitting,
              onPressed: state.canPunch ? () => submitPunch(context) : null,
            ),
          if (retry) ...[
            SizedBox(height: 10.h),
            CustomButton(label: l.retry, variant: ButtonVariant.ghost, onPressed: cubit.start),
          ],
        ],
      ),
    );
  }
}

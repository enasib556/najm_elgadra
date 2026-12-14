import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/approval_card.dart';
import 'package:hr/core/widgets/list/review_line.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_state.dart';
import 'package:hr/features/manual_attendance/ui/widgets/manual_details_step.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// Step 4: review before sending for approval.
class ManualReviewStep extends StatelessWidget {
  final ManualState state;

  const ManualReviewStep({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final team = context.watch<TeamCubit>().state;
    final lang = VariablesCache.languageCode ?? 'ar';
    final gap = EdgeInsets.only(bottom: 10.h);
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Text(l.reviewSend, style: AppTextStyle.font16W700),
        ),
        AppCard(
          margin: gap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.employeesLabel, style: AppTextStyle.label),
              SizedBox(height: 8.h),
              Wrap(
                spacing: 6.w,
                runSpacing: 6.h,
                children: [
                  for (final c in state.selected)
                    StatusChip(team.byCode(c)?.displayName(lang) ?? c, tone: ChipTone.navy),
                ],
              ),
            ],
          ),
        ),
        AppCard(
          margin: gap,
          child: Column(
            children: [
              ReviewLine(l.siteLabel, ManualDetailsStep.siteName(context, state.projectId)),
              ReviewLine(l.movementLabel, ManualDetailsStep.types(context)[state.type]),
              ReviewLine(l.timeLabel, _time(context)),
              ReviewLine(l.reasonLabel, ManualDetailsStep.reasons(context)[state.reason], last: true),
            ],
          ),
        ),
        if (state.photo != null)
          AppCard(
            margin: gap,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.file(File(state.photo!.path), width: 56.r, height: 56.r, fit: BoxFit.cover),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.photoProof, style: AppTextStyle.font14W700),
                    Text(l.photoVisible, style: AppTextStyle.label),
                  ],
                ),
              ],
            ),
          ),
        ApprovalCard(title: l.approvalPathOwner, labels: [l.stepUpload, l.stepOwnerTwo, l.stepRecordAttendance]),
      ],
    );
  }

  String _time(BuildContext context) {
    final t = [
      if (state.needsIn) state.inTime.format(context),
      if (state.needsOut) state.outTime.format(context),
    ].join(' ← ');
    return '${Fmt.dayDate(state.day)} — $t';
  }
}

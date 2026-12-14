import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/features/safety/data/model/safety_group.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/approval_card.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_state.dart';
import 'package:hr/features/safety/ui/widgets/person_head.dart';

/// Step 3: per-person items + totals per item.
class SafetyReviewStep extends StatelessWidget {
  final SafetyState state;

  const SafetyReviewStep({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    String n(String i) => SafetyCatalog.label(i, VariablesCache.languageCode ?? 'ar');
    final totals = <String, int>{};
    for (final c in state.selected) {
      for (final i in state.picksOf(c)) {
        totals[i] = (totals[i] ?? 0) + 1;
      }
    }
    Widget card(List<Widget> children) => AppCard(
      radius: 16,
      padding: EdgeInsets.all(12.r),
      margin: EdgeInsets.only(bottom: 8.h),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
    Widget chips(List<Widget> c) => Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Wrap(spacing: 5.w, runSpacing: 5.h, children: c),
    );
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: Text(l.reviewRequest, style: AppTextStyle.font16W700),
        ),
        for (final c in state.selected)
          card([
            PersonHead(code: c),
            chips([for (final i in state.picksOf(c)) StatusChip(n(i), tone: ChipTone.neutral)]),
          ]),
        card([
          Text(l.stockTotal, style: AppTextStyle.font13_5W700),
          chips([for (final e in totals.entries) StatusChip('${n(e.key)} × ${e.value}', tone: ChipTone.blue)]),
        ]),
        InfoNote(l.safetyNote),
        ApprovalCard(title: l.approvalPath, labels: [l.stepYou, l.stepOwner, l.stepIssue]),
      ],
    );
  }
}

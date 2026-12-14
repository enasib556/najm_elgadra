import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/approval_steps.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/requests/data/model/request_item.dart';

/// `.req`: title, code • date, status chip and the server approval path.
class RequestCard extends StatelessWidget {
  final RequestItem item;
  final bool fresh;
  final VoidCallback? onTap;

  const RequestCard({super.key, required this.item, this.fresh = false, this.onTap});

  static (String, ChipTone) statusOf(BuildContext context, RequestStatus s) {
    final l = context.l10n;
    return switch (s) {
      RequestStatus.pending => (l.filterPending, ChipTone.amber),
      RequestStatus.approved => (l.filterApproved, ChipTone.green),
      RequestStatus.rejected => (l.filterRejected, ChipTone.red),
      RequestStatus.cancelled => (l.filterCancelled, ChipTone.neutral),
    };
  }

  @override
  Widget build(BuildContext context) {
    final (label, tone) = statusOf(context, item.status);
    final lang = VariablesCache.languageCode ?? 'ar';
    final sub = [item.code, if (item.createdAt != null) Fmt.date(item.createdAt), ?item.project].join(' • ');
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AppCard(
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.all(14.r),
        ringColor: fresh ? AppColor.amber : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: AppTextStyle.font14_5W700),
                      Text(sub, style: AppTextStyle.label),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                StatusChip(label, tone: tone),
              ],
            ),
            if (item.steps.isNotEmpty)
              ApprovalSteps(
                labels: [for (final s in item.steps) lang == 'en' ? (s.labelEn ?? s.label) : s.label],
                done: item.done,
                pulseCurrent: item.status == RequestStatus.pending,
              ),
            if (item.note != null && item.note!.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text(item.note!, style: AppTextStyle.label),
              ),
          ],
        ),
      ),
    );
  }
}

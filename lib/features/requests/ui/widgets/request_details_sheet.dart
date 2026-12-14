import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/list/attachment_strip.dart';
import 'package:hr/core/widgets/list/review_line.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/requests/data/model/request_item.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/features/requests/ui/widgets/request_card.dart';

/// Request details with every approval step; pending requests can be cancelled.
class RequestDetailsSheet extends StatefulWidget {
  final RequestItem item;

  const RequestDetailsSheet({super.key, required this.item});

  @override
  State<RequestDetailsSheet> createState() => _RequestDetailsSheetState();
}

class _RequestDetailsSheetState extends State<RequestDetailsSheet> {
  bool _busy = false;
  late RequestItem _item = widget.item;

  /// The list row is a summary; the detail carries the files and the decision.
  @override
  void initState() {
    super.initState();
    getIt<RequestsRepo>().get(widget.item.id).then((r) {
      final full = r.when(success: (d) => d, failure: (_) => null);
      if (full != null && mounted) setState(() => _item = full);
    });
  }

  Future<void> _cancel() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        content: Text(l.cancelRequestAsk),
        actions: [
          TextButton(onPressed: () => c.pop(false), child: Text(l.back)),
          TextButton(onPressed: () => c.pop(true), child: Text(l.confirm)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    final err = await getIt<RequestsCubit>().cancel(widget.item.id);
    if (!mounted) return;
    setState(() => _busy = false);
    AppToast.show(context, err ?? l.requestCancelled, success: err == null);
    if (err == null) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final r = _item;
    final lang = VariablesCache.languageCode ?? 'ar';
    final (label, tone) = RequestCard.statusOf(context, r.status);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(r.title, style: AppTextStyle.font18W700)),
            StatusChip(label, tone: tone),
          ],
        ),
        SizedBox(height: 10.h),
        ReviewLine(l.requestNumber, r.code),
        if (r.createdAt != null) ReviewLine(l.dayLabel, Fmt.date(r.createdAt)),
        if (r.project != null) ReviewLine(l.siteLabel, r.project!),
        ReviewLine(l.detailsLabel, r.summary, last: r.decidedBy == null),
        if (r.decidedBy != null) ReviewLine(l.decidedByLabel, r.decidedBy!, last: true),
        if (r.attachments.isNotEmpty) ...[
          SizedBox(height: 10.h),
          Text(l.attachmentsLabel, style: AppTextStyle.font14W700),
          AttachmentStrip(urls: r.attachments),
        ],
        if (r.steps.isNotEmpty) ...[
          SizedBox(height: 12.h),
          Text(l.approvalPath, style: AppTextStyle.font14W700),
          for (final s in r.steps)
            ReviewLine(lang == 'en' ? (s.labelEn ?? s.label) : s.label, _stepStatus(context, s.status)),
        ],
        if (r.note != null && r.note!.isNotEmpty) Text(r.note!, style: AppTextStyle.label),
        if (r.status == RequestStatus.pending) ...[
          SizedBox(height: 14.h),
          CustomButton(label: l.cancelRequest, variant: ButtonVariant.ghost, loading: _busy, onPressed: _cancel),
        ],
      ],
    );
  }

  String _stepStatus(BuildContext context, String s) {
    final l = context.l10n;
    return switch (s) {
      'approved' => l.filterApproved,
      'rejected' => l.filterRejected,
      'pending' => l.filterPending,
      _ => '—',
    };
  }
}

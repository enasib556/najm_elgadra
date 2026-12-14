import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/features/inbox/data/repo/inbox_repo.dart';
import 'package:hr/features/notifications/data/notifications_repo.dart';

/// A notification in full; when it points to a message, that message's
/// whole text is fetched (the notification body is often a preview).
class NotificationSheet extends StatefulWidget {
  final AppNotification n;

  const NotificationSheet({super.key, required this.n});

  @override
  State<NotificationSheet> createState() => _NotificationSheetState();
}

class _NotificationSheetState extends State<NotificationSheet> {
  late String _title = widget.n.title, _body = widget.n.body;

  @override
  void initState() {
    super.initState();
    final id = widget.n.messageId;
    if (id == null) return;
    getIt<InboxRepo>().open(id).then((r) {
      final m = r.when(success: (m) => m, failure: (_) => null);
      if (m == null || !mounted) return;
      setState(() {
        if (m.subject.isNotEmpty) _title = m.subject;
        if (m.body.isNotEmpty) _body = m.body;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final at = widget.n.at;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(_title, style: AppTextStyle.font18W700),
        SizedBox(height: 4.h),
        Text('${Fmt.date(at)} • ${Fmt.time(at)}', style: AppTextStyle.label),
        SizedBox(height: 12.h),
        Text(_body, style: AppTextStyle.font14W400.copyWith(color: AppColor.ink2, height: 1.8)),
      ],
    );
  }
}

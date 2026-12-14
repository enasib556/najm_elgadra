import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/notifications/logic/notifications_cubit.dart';
import 'package:hr/features/notifications/ui/notification_sheet.dart';
import 'package:hr/features/requests/data/model/request_item.dart';
import 'package:hr/features/requests/ui/widgets/request_details_sheet.dart';

/// Notifications (`me/notifications`): unread ones have a red edge.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = context.watch<NotificationsCubit>().state;
    final cubit = context.read<NotificationsCubit>();
    return PopScope(
      onPopInvokedWithResult: (_, _) => getIt<HomeCubit>().load(),
      child: Scaffold(
        body: ScreenBody(
          onRefresh: cubit.load,
          children: [
            ScreenTopBar(
              title: l.notificationsTitle,
              trailing: s.unread == 0
                  ? null
                  : TextButton(
                      onPressed: cubit.readAll,
                      child: Text(l.markAllRead, style: AppTextStyle.font13W700),
                    ),
            ),
            AsyncView(
              loading: s.loading,
              error: s.error,
              empty: s.items.isEmpty,
              onRetry: cubit.load,
              builder: (_) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final n in s.items)
                    GestureDetector(
                      onTap: () {
                        if (!n.read) cubit.read(n.id);
                        showAppSheet(
                          context,
                          (_) => n.requestId == null
                              ? NotificationSheet(n: n)
                              // The sheet loads the full request (status, path, files).
                              : RequestDetailsSheet(
                                  item: RequestItem(
                                    id: n.requestId!,
                                    code: '',
                                    type: '',
                                    title: n.title,
                                    summary: n.body,
                                    status: RequestStatus.pending,
                                  ),
                                ),
                        );
                      },
                      child: AppCard(
                        margin: EdgeInsets.only(bottom: 8.h),
                        ringColor: n.read ? null : AppColor.red,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(n.title, style: AppTextStyle.font14W700),
                            if (n.body.isNotEmpty)
                              Text(n.body, style: AppTextStyle.label, maxLines: 2, overflow: TextOverflow.ellipsis),
                            SizedBox(height: 4.h),
                            Text('${Fmt.date(n.at)} • ${Fmt.time(n.at)}', style: AppTextStyle.label),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/app_features/selection_cubit/selection_cubit.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/form/filter_bar.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/requests/data/model/request_item.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/features/requests/ui/widgets/request_card.dart';
import 'package:hr/features/requests/ui/widgets/request_details_sheet.dart';
import 'package:hr/features/requests/ui/widgets/requests_fab.dart';

/// M13 / M46: my requests (`me/requests`) with status filters and a FAB.
class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final role = context.select((SessionCubit c) => c.state.role);
    final s = context.watch<RequestsCubit>().state;
    final filter = context.watch<SelectionCubit>().state;
    final q = context.watch<SearchCubit>();
    final items = s.items
        .where((r) => filter == 0 || r.status == RequestStatus.values[filter - 1])
        .where((r) => q.hit([r.code, r.title, r.summary, r.project]))
        .toList();
    final cubit = context.read<RequestsCubit>();
    return Stack(
      children: [
        ScreenBody(
          bottom: 180,
          onRefresh: cubit.load,
          children: [
            ScreenTopBar(title: role == UserRole.employee ? l.requestsTitle : l.requestsRaisedTitle, showBack: false),
            FilterBar(
              labels: [l.filterAll, l.filterPending, l.filterApproved, l.filterRejected, l.filterCancelled],
              selected: filter,
              onChanged: context.read<SelectionCubit>().select,
            ),
            SearchField(hint: l.searchRequests, onChanged: q.set),
            AsyncView(
              loading: s.loading,
              error: s.error,
              empty: items.isEmpty,
              onRetry: cubit.load,
              builder: (_) => Column(
                children: [
                  for (var i = 0; i < items.length; i++)
                    FadeUp(
                      key: ValueKey('$filter-${items[i].id}'),
                      delay: Duration(milliseconds: i.clamp(0, 8) * 60),
                      child: RequestCard(
                        item: items[i],
                        fresh: items[i].code == s.fresh,
                        onTap: () => showAppSheet(context, (_) => RequestDetailsSheet(item: items[i])),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        PositionedDirectional(
          end: 18.w,
          bottom: 108.h,
          child: RequestsFab(role: role),
        ),
      ],
    );
  }
}

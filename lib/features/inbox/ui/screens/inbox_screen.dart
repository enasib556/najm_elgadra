import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/form/choice_chips.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_cubit.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_state.dart';
import 'package:hr/features/inbox/ui/widgets/compose_box.dart';
import 'package:hr/features/inbox/ui/widgets/message_card.dart';

/// M21–M23: messages & circulars with tabs, expandable cards and compose.
class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<InboxCubit>();
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: BlocBuilder<InboxCubit, InboxState>(
        builder: (context, s) {
          final q = context.watch<SearchCubit>();
          final shown = s.visible.where((m) => q.hit([m.subject, m.body, m.sender])).toList();
          return Scaffold(
            body: ScreenBody(
              onRefresh: cubit.load,
              children: [
                ScreenTopBar(
                  title: l.inboxTitle,
                  trailing: StatusChip('${s.unread}', tone: ChipTone.red),
                ),
                CustomButton(label: l.newMessageToAdmin, height: 46, onPressed: cubit.toggleCompose),
                SizedBox(height: 12.h),
                ChoiceChips(
                  options: [l.filterAll, l.tabLetters, l.tabMine, l.tabCircs],
                  selected: s.tab.index,
                  onChanged: (i) => cubit.setTab(InboxTab.values[i]),
                ),
                SizedBox(height: 12.h),
                SearchField(hint: l.searchMessages, onChanged: q.set),
                if (s.composing) const ComposeBox(),
                AsyncView(
                  loading: s.loading,
                  error: s.error,
                  empty: shown.isEmpty,
                  onRetry: cubit.load,
                  builder: (_) => Column(
                    children: [
                      for (final (i, m) in shown.indexed)
                        FadeUp(
                          key: ValueKey(m.id),
                          delay: Duration(milliseconds: 40 * (i.clamp(0, 8))),
                          child: MessageCard(m: m, open: s.openId == m.id),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

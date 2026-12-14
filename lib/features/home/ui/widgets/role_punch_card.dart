import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/home/punch_card.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';

/// Compact punch card of the engineer / supervisor homes, from `me/home`.
class RolePunchCard extends StatelessWidget {
  final HomeState s;

  const RolePunchCard({super.key, required this.s});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = VariablesCache.languageCode ?? 'ar';
    final user = context.watch<SessionCubit>().state.user;
    final sites = (user?.projects ?? const []).map((p) => p.label(lang)).join('، ');
    return AsyncView(
      loading: s.loading,
      error: s.error,
      empty: s.home == null,
      onRetry: context.read<HomeCubit>().load,
      builder: (_) {
        final h = s.home!;
        final sh = h.shift;
        return PunchCard(
          caption: l.engPunchCaption,
          shift: sh == null ? l.noShiftToday : '${Fmt.hhmm(sh.start)} ← ${Fmt.hhmm(sh.end)}',
          sites: l.sitesLine(sites),
          buttonLabel: h.punch.checkedIn ? l.punchOut : l.punchIn,
          punchedIn: h.punch.checkedIn,
          onPunch: () => context.pushNamed(Routes.punchScreen),
        );
      },
    );
  }
}

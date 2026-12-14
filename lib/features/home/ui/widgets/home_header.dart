import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/widgets/home/circular_banner.dart';
import 'package:hr/core/widgets/home/hello_header.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';

/// Greeting + bell + latest circular — shared by the three home screens.
class HomeHeader extends StatelessWidget {
  final HomeState home;

  /// Caption under the name (default: greeting by time of day).
  final String? caption;
  final Gradient? gradient;

  const HomeHeader({super.key, required this.home, this.caption, this.gradient});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final user = context.watch<SessionCubit>().state.user;
    void inbox() => context.pushNamed(Routes.inboxScreen);
    final greeting = DateTime.now().hour < 12 ? l.greetingMorning : l.greetingEvening;
    final circular = home.circular;
    return Column(
      children: [
        HelloHeader(
          initials: user?.initials ?? '',
          photo: user?.avatar,
          caption: caption ?? greeting,
          name: user?.displayName(VariablesCache.languageCode ?? 'ar') ?? '',
          unread: (home.home?.unreadNotifications ?? 0) > 0,
          gradient: gradient,
          onBell: () => context.pushNamed(Routes.notificationsScreen),
        ),
        if (circular != null) CircularBanner(text: circular.subject, onTap: inbox),
      ],
    );
  }
}

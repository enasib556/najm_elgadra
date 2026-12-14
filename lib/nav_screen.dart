import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/session_state.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/features/home/logic/home_cubit/home_cubit.dart';
import 'package:hr/features/home/logic/home_cubit/home_state.dart';
import 'package:hr/nav/app_bottom_nav.dart';
import 'package:hr/nav/nav_cubit.dart';
import 'package:hr/nav/nav_pages.dart';
import 'package:hr/nav/nav_tab.dart';

/// Bottom-navigation shell; tabs depend on the signed-in role.
class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  @override
  void initState() {
    super.initState();
    getIt<HomeCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final nav = getIt<NavCubit>();
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: nav),
        BlocProvider.value(value: getIt<HomeCubit>()),
      ],
      child: BlocBuilder<SessionCubit, SessionState>(
        buildWhen: (a, b) => a.role != b.role,
        builder: (context, session) {
          final tabs = NavTabs.of(session.role);
          return BlocBuilder<NavCubit, NavTab>(
            builder: (context, current) {
              final shown = tabs.contains(current) ? current : NavTab.home;
              return Scaffold(
                extendBody: true,
                body: IndexedStack(
                  index: tabs.indexOf(shown),
                  children: [for (final t in tabs) navPage(t, session.role)],
                ),
                bottomNavigationBar: BlocSelector<HomeCubit, HomeState, int>(
                  selector: (h) => h.home?.pendingRequests ?? 0,
                  builder: (context, badge) => AppBottomNav(
                    tabs: tabs,
                    current: shown,
                    badge: badge,
                    onTap: (t) => t == NavTab.punch ? context.pushNamed(Routes.punchScreen) : nav.select(t),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

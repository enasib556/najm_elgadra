import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/routing/slide_page_route.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_cubit.dart';
import 'package:hr/features/inbox/ui/screens/inbox_screen.dart';
import 'package:hr/features/profile/ui/screens/sites_screen.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_cubit.dart';
import 'package:hr/features/punch/ui/screens/punch_screen.dart';
import 'package:hr/features/requests/ui/screens/correction_screen.dart';
import 'package:hr/features/requests/ui/screens/leave_screen.dart';
import 'package:hr/features/requests/ui/screens/other_request_screen.dart';
import 'package:hr/features/schedule/ui/screens/schedule_screen.dart';
import 'package:hr/features/notifications/logic/notifications_cubit.dart';
import 'package:hr/features/notifications/ui/notifications_screen.dart';
import 'package:hr/features/profile/logic/profile_cubit.dart';

/// Routes shared by every role (punch, schedule, requests, inbox, sites).
Route? employeeRoutes(RouteSettings s) {
  Route page(Widget w) => SlidePageRoute(page: w, settings: s);
  return switch (s.name) {
    Routes.punchScreen => page(BlocProvider(create: (_) => getIt<PunchCubit>(), child: const PunchScreen())),
    Routes.scheduleScreen => page(const ScheduleScreen()),
    Routes.correctionScreen => page(CorrectionScreen(day: s.arguments as DateTime?)),
    Routes.leaveScreen => page(const LeaveScreen()),
    Routes.otherRequestScreen => page(const OtherRequestScreen()),
    Routes.sitesScreen => page(
      BlocProvider(create: (_) => getIt<ProfileCubit>()..loadSites(), child: const SitesScreen()),
    ),
    Routes.inboxScreen => page(BlocProvider(create: (_) => getIt<InboxCubit>()..load(), child: const InboxScreen())),
    Routes.notificationsScreen => page(
      BlocProvider(create: (_) => getIt<NotificationsCubit>()..load(), child: const NotificationsScreen()),
    ),
    _ => null,
  };
}

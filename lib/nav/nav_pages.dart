import 'package:flutter/material.dart';

import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/features/engineer_home/ui/screens/engineer_home_screen.dart';
import 'package:hr/features/home/ui/screens/employee_home_screen.dart';
import 'package:hr/features/profile/ui/screens/profile_screen.dart';
import 'package:hr/features/record/ui/screens/record_screen.dart';
import 'package:hr/features/requests/ui/screens/requests_provider.dart';
import 'package:hr/features/supervisor_home/ui/screens/supervisor_home_screen.dart';
import 'package:hr/features/team/ui/screens/team_provider.dart';
import 'package:hr/nav/nav_tab.dart';

/// Tab body for [tab]; punch has no body (it is pushed as a route).
Widget navPage(NavTab tab, UserRole role) => switch (tab) {
  NavTab.home => switch (role) {
    UserRole.employee => const EmployeeHomeScreen(),
    UserRole.engineer => const EngineerHomeScreen(),
    UserRole.supervisor => const SupervisorHomeScreen(),
  },
  NavTab.record => const RecordScreen(),
  NavTab.requests => const RequestsProvider(),
  NavTab.profile => const ProfileScreen(),
  NavTab.team => const TeamProvider(embedded: true),
  NavTab.punch => const SizedBox.shrink(),
};

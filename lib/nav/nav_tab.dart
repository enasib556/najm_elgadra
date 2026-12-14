import 'package:hr/core/app_features/session_cubit/user_role.dart';

enum NavTab { home, record, punch, requests, profile, team }

/// Bottom-nav order per role (prototype NAVS).
abstract final class NavTabs {
  static List<NavTab> of(UserRole role) => switch (role) {
    UserRole.employee => const [NavTab.home, NavTab.record, NavTab.punch, NavTab.requests, NavTab.profile],
    UserRole.engineer => const [NavTab.home, NavTab.team, NavTab.punch, NavTab.requests, NavTab.profile],
    UserRole.supervisor => const [NavTab.home, NavTab.team, NavTab.punch, NavTab.requests, NavTab.profile],
  };
}

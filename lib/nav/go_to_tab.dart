import 'package:flutter/material.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/nav/nav_cubit.dart';
import 'package:hr/nav/nav_tab.dart';

/// Pops back to the nav shell and selects [tab] (prototype `go(x,{root:true})`).
void goToTab(BuildContext context, NavTab tab) {
  getIt<NavCubit>().select(tab);
  Navigator.of(context).popUntil((r) => r.settings.name == Routes.navScreen || r.isFirst);
}

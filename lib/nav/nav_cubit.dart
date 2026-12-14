import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/nav/nav_tab.dart';

/// Selected bottom-nav tab; global so pushed flows can return to a tab.
class NavCubit extends Cubit<NavTab> {
  NavCubit() : super(NavTab.home);

  void select(NavTab tab) => emit(tab);

  void reset() => emit(NavTab.home);
}

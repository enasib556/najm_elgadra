import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/routing/slide_page_route.dart';
import 'package:hr/features/equipment/data/equipment_repo.dart';
import 'package:hr/features/equipment/logic/equipment_cubit/equipment_cubit.dart';
import 'package:hr/features/equipment/ui/screens/equipment_screen.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_cubit.dart';
import 'package:hr/features/extras/ui/screens/extras_screen.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_cubit.dart';
import 'package:hr/features/manual_attendance/ui/screens/manual_attendance_screen.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/rental/ui/screens/add_rental_screen.dart';
import 'package:hr/features/rental/ui/screens/rental_provider.dart';
import 'package:hr/features/rental/ui/screens/stop_rental_screen.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/safety/data/safety_repo.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_cubit.dart';
import 'package:hr/features/safety/ui/screens/safety_screen.dart';
import 'package:hr/features/team/logic/team_cubit/employee_filter_cubit.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';
import 'package:hr/features/team/ui/screens/team_provider.dart';

/// Engineer / supervisor routes.
Route? engineerRoutes(RouteSettings s) {
  Route page(Widget w) => SlidePageRoute(page: w, settings: s);
  // Shared team list (loaded once), for screens that pick people.
  BlocProvider<TeamCubit> team() => BlocProvider.value(value: getIt<TeamCubit>()..ensure());
  return switch (s.name) {
    Routes.teamScreen => page(const TeamProvider()),
    Routes.manualScreen => page(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => getIt<ManualCubit>()..start()),
          BlocProvider(create: (_) => EmployeeFilterCubit()),
          team(),
        ],
        child: const ManualAttendanceScreen(),
      ),
    ),
    Routes.extrasScreen => page(
      MultiBlocProvider(
        providers: [
          team(),
          BlocProvider(create: (_) => ExtrasCubit(getIt<TeamCubit>(), getIt<RequestsRepo>())),
        ],
        child: const ExtrasScreen(),
      ),
    ),
    Routes.safetyScreen => page(
      MultiBlocProvider(
        providers: [
          team(),
          BlocProvider(create: (_) => SearchCubit()),
          BlocProvider(
            create: (_) =>
                SafetyCubit(getIt<TeamCubit>(), getIt<SafetyRepo>(), getIt<SessionCubit>(), getIt<RentalRepo>()),
          ),
        ],
        child: const SafetyScreen(),
      ),
    ),
    Routes.rentalScreen => page(const RentalProvider()),
    Routes.stopRentalScreen => page(const StopRentalScreen()),
    Routes.addRentalScreen => page(const AddRentalScreen()),
    Routes.equipmentScreen => page(
      BlocProvider(
        create: (_) => EquipmentCubit(getIt<EquipmentRepo>(), getIt<SessionCubit>())..load(),
        child: const EquipmentScreen(),
      ),
    ),
    _ => null,
  };
}

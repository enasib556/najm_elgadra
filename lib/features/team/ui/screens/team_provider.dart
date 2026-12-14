import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/features/team/logic/team_cubit/employee_filter_cubit.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';
import 'package:hr/features/team/ui/screens/team_screen.dart';

/// Team screen as a route or as the engineer's "team" tab ([embedded]).
class TeamProvider extends StatelessWidget {
  final bool embedded;

  const TeamProvider({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<TeamCubit>()..ensure()),
        BlocProvider(create: (_) => EmployeeFilterCubit()),
      ],
      child: TeamScreen(embedded: embedded),
    );
  }
}

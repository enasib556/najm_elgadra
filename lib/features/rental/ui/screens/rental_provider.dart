import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/rental/logic/rental_cubit/rental_cubit.dart';
import 'package:hr/features/rental/ui/screens/rental_screen.dart';

/// Rental attendance as a route or as the supervisor's tab ([embedded]).
class RentalProvider extends StatelessWidget {
  final bool embedded;

  const RentalProvider({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RentalCubit(getIt<RentalRepo>(), getIt<SessionCubit>())..load(),
      child: RentalScreen(embedded: embedded),
    );
  }
}

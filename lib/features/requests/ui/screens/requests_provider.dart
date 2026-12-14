import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/app_features/selection_cubit/selection_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/features/requests/logic/requests_cubit/requests_cubit.dart';
import 'package:hr/features/requests/ui/screens/requests_screen.dart';

/// Requests tab: shared submitted-requests cubit + local filter selection.
class RequestsProvider extends StatelessWidget {
  const RequestsProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<RequestsCubit>()..ensure()),
        BlocProvider(create: (_) => SelectionCubit()),
        BlocProvider(create: (_) => SearchCubit()),
      ],
      child: const RequestsScreen(),
    );
  }
}

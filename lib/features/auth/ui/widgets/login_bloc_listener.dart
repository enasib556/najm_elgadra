import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/features/auth/logic/login_cubit/login_cubit.dart';
import 'package:hr/features/auth/logic/login_cubit/login_state.dart';
import 'package:hr/features/auth/ui/widgets/device_block_sheet.dart';
import 'package:hr/nav/nav_cubit.dart';
import 'package:hr/nav/nav_tab.dart';

class LoginBlocListener extends StatelessWidget {
  const LoginBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (_, s) => s.result != null || s.error != null || s.device != null,
      listener: (context, state) async {
        if (state.device != null) return showDeviceBlock(context, state.device!);
        if (state.error != null) return AppToast.show(context, state.error!);
        final res = state.result!;
        await context.read<SessionCubit>().signIn(res.token, res.user);
        if (!context.mounted) return;
        if (res.user.mustChangePassword) return context.pushNamedAndRemoveUntil(Routes.changePasswordScreen);
        getIt<NavCubit>().select(NavTab.home);
        context.pushNamedAndRemoveUntil(Routes.navScreen);
      },
      child: const SizedBox.shrink(),
    );
  }
}

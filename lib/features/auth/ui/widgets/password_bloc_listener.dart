import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/features/auth/logic/password_cubit/password_cubit.dart';
import 'package:hr/features/auth/logic/password_cubit/password_state.dart';

/// Toasts errors / server messages; leaves the screen when done.
class PasswordBlocListener extends StatelessWidget {
  /// Where to go when done: login (forgot) or the app (forced change).
  final String doneRoute;

  const PasswordBlocListener({super.key, required this.doneRoute});

  @override
  Widget build(BuildContext context) {
    return BlocListener<PasswordCubit, PasswordState>(
      listenWhen: (_, s) => s.error != null || s.info != null || s.done,
      listener: (context, s) {
        if (s.error != null) return AppToast.show(context, s.error!);
        AppToast.show(context, s.info ?? context.l10n.passwordChanged, success: true);
        if (s.done) context.pushNamedAndRemoveUntil(doneRoute);
      },
      child: const SizedBox.shrink(),
    );
  }
}

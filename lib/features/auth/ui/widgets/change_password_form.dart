import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/features/auth/logic/password_cubit/password_cubit.dart';
import 'package:hr/features/auth/logic/password_cubit/password_state.dart';
import 'package:hr/features/auth/ui/widgets/auth_sheet.dart';

/// Forced password change (`mustChangePassword`) → `auth/change-password`.
class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({super.key});

  void _save(BuildContext context) {
    final c = context.read<PasswordCubit>();
    final l = context.l10n;
    final err = c.validateNew();
    if (err != null) return c.showError(err == 'short' ? l.passwordTooShort : l.passwordsMismatch);
    c.change();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.read<PasswordCubit>();
    return BlocBuilder<PasswordCubit, PasswordState>(
      builder: (context, s) => AuthSheet(
        children: [
          AppTextField(label: l.currentPassword, controller: c.current, obscure: true),
          AppTextField(label: l.newPassword, controller: c.password, obscure: true),
          AppTextField(label: l.confirmPassword, controller: c.confirm, obscure: true),
          CustomButton(label: l.save, loading: s.loading, onPressed: () => _save(context)),
        ],
      ),
    );
  }
}

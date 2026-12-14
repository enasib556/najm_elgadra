import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/features/auth/logic/password_cubit/password_cubit.dart';
import 'package:hr/features/auth/logic/password_cubit/password_state.dart';
import 'package:hr/features/auth/ui/widgets/auth_sheet.dart';

/// Step 1: account number → `forgot-password`. Step 2: code + new password.
class ForgotForm extends StatelessWidget {
  const ForgotForm({super.key});

  void _reset(BuildContext context) {
    final c = context.read<PasswordCubit>();
    final l = context.l10n;
    final err = c.validateNew();
    if (err != null) return c.showError(err == 'short' ? l.passwordTooShort : l.passwordsMismatch);
    c.reset();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.read<PasswordCubit>();
    return BlocBuilder<PasswordCubit, PasswordState>(
      builder: (context, s) => AuthSheet(
        children: [
          AppTextField(label: l.identifierLabel, controller: c.identifier, textDirection: TextDirection.ltr),
          if (s.step == 0) ...[
            InfoNote(l.forgotNote, tone: NoteTone.amber, bottom: 0),
            CustomButton(label: l.sendCode, loading: s.loading, onPressed: c.sendCode),
          ] else ...[
            AppTextField(
              label: l.resetCode,
              hint: l.resetCodeHint,
              controller: c.code,
              keyboardType: TextInputType.number,
              textDirection: TextDirection.ltr,
            ),
            AppTextField(label: l.newPassword, controller: c.password, obscure: true),
            AppTextField(label: l.confirmPassword, controller: c.confirm, obscure: true),
            CustomButton(label: l.resetPassword, loading: s.loading, onPressed: () => _reset(context)),
          ],
          TextButton(
            onPressed: () => context.pop(),
            child: Text(l.backToLogin, style: AppTextStyle.font13_5W600.copyWith(color: AppColor.navyText)),
          ),
        ],
      ),
    );
  }
}

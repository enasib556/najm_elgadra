import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/features/auth/logic/login_cubit/login_cubit.dart';
import 'package:hr/features/auth/logic/login_cubit/login_state.dart';
import 'package:hr/features/auth/ui/widgets/auth_sheet.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    final l = context.l10n;
    return AuthSheet(
      children: [
        AppTextField(
          label: l.loginUserLabel,
          hint: l.userHint,
          controller: cubit.codeController,
          textDirection: TextDirection.ltr,
        ),
        AppTextField(label: l.passwordLabel, hint: l.passwordHint, controller: cubit.passwordController, obscure: true),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Row(
            children: [
              Expanded(
                child: Text(l.loginOwnerNote, style: AppTextStyle.font12_5W400.copyWith(color: AppColor.muted)),
              ),
              InkWell(
                onTap: () => context.pushNamed(Routes.forgotPasswordScreen),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Text(
                    l.forgotPasswordLink,
                    style: AppTextStyle.font12_5W600.copyWith(color: AppColor.navyText),
                  ),
                ),
              ),
            ],
          ),
        ),
        BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) => CustomButton(
            label: l.loginButton,
            loading: state.loading,
            onPressed: () => cubit.login(emptyMessage: l.loginRequired, dashboardMessage: l.dashboardAccount),
          ),
        ),
        SizedBox(height: 80.h),
        Text(
          l.loginPlatforms,
          textAlign: TextAlign.center,
          style: AppTextStyle.font12W400.copyWith(color: AppColor.muted),
        ),
      ],
    );
  }
}

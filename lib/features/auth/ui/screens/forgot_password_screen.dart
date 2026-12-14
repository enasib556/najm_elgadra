import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/icon_square_button.dart';
import 'package:hr/features/auth/ui/widgets/auth_hero.dart';
import 'package:hr/features/auth/ui/widgets/change_password_form.dart';
import 'package:hr/features/auth/ui/widgets/forgot_form.dart';
import 'package:hr/features/auth/ui/widgets/password_bloc_listener.dart';

/// M03 — Forgot password; with [change] the forced password change.
class ForgotPasswordScreen extends StatelessWidget {
  final bool change;

  const ForgotPasswordScreen({super.key, this.change = false});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColor.navy,
        body: SingleChildScrollView(
          child: Column(
            children: [
              AuthHero(
                height: 330,
                topAction: change
                    ? null
                    : IconSquareButton(
                        icon: AssetsManager.back,
                        background: AppColor.white10,
                        iconColor: AppColor.white,
                        shadow: false,
                        tooltip: context.l10n.back,
                        onTap: () => context.pop(),
                      ),
                badge: Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(color: AppColor.white, borderRadius: BorderRadius.circular(14.r)),
                  child: const Center(child: AppIcon(AssetsManager.lock, size: 26, color: AppColor.red)),
                ),
                title: change ? context.l10n.changePasswordTitle : context.l10n.forgotTitle,
                subtitle: change ? context.l10n.changePasswordSub : context.l10n.forgotSubtitle,
              ),
              if (change) const ChangePasswordForm() else const ForgotForm(),
              PasswordBlocListener(doneRoute: change ? Routes.navScreen : Routes.loginScreen),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/features/auth/ui/widgets/auth_hero.dart';
import 'package:hr/features/auth/ui/widgets/login_bloc_listener.dart';
import 'package:hr/features/auth/ui/widgets/login_form.dart';

/// M02 — Login.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                height: 300,
                badge: SvgPicture.asset(AssetsManager.logo, width: 52.r, height: 52.r),
                title: context.l10n.loginWelcome,
                subtitle: context.l10n.loginSubtitle,
              ),
              const LoginForm(),
              const LoginBlocListener(),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/icon_square_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';

/// `.maptop`: back, "my sites" pill, recenter.
class MapTopBar extends StatelessWidget {
  final VoidCallback onRecenter;

  const MapTopBar({super.key, required this.onRecenter});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Row(
      children: [
        IconSquareButton(icon: AssetsManager.back, tooltip: l.back, onTap: () => context.pop()),
        const Spacer(),
        GestureDetector(
          onTap: () => context.pushNamed(Routes.sitesScreen),
          child: Container(
            height: 40.r,
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColor.card,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: AppShadow.card,
            ),
            child: Text(
              l.mySitesCount(context.watch<SessionCubit>().state.user?.projects.length ?? 0),
              style: AppTextStyle.font13W600.copyWith(color: AppColor.ink2),
            ),
          ),
        ),
        const Spacer(),
        IconSquareButton(icon: AssetsManager.recenter, tooltip: l.recenter, onTap: onRecenter),
      ],
    );
  }
}

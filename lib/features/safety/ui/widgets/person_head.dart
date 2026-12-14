import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/list/initials_avatar.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_cubit.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// Small avatar + name row used in safety cards.
class PersonHead extends StatelessWidget {
  final String code;

  const PersonHead({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    final e = getIt<TeamCubit>().byCode(code);
    final w = context.read<SafetyCubit>().state.rentalOf(code);
    return Row(
      children: [
        InitialsAvatar(e?.initials ?? w?.initials ?? '', size: 34, radius: 11, fontSize: 12),
        SizedBox(width: 10.w),
        Flexible(child: Text(e?.displayName(context.lang) ?? w?.name ?? code, style: AppTextStyle.font14W700)),
      ],
    );
  }
}

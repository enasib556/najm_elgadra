import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// `.selbar`: navy chips of the selected employees (pop-in), or a hint.
class SelectedChips extends StatelessWidget {
  final Iterable<String> codes;

  const SelectedChips({super.key, required this.codes});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 28.h),
      margin: EdgeInsets.only(bottom: 10.h),
      alignment: AlignmentDirectional.centerStart,
      child: codes.isEmpty
          ? Text(context.l10n.noEmployeeSelected, style: AppTextStyle.label)
          : Wrap(
              spacing: 6.w,
              runSpacing: 6.h,
              children: [
                for (final c in codes)
                  TweenAnimationBuilder<double>(
                    key: ValueKey(c),
                    tween: Tween(begin: 0.6, end: 1),
                    duration: const Duration(milliseconds: 300),
                    curve: const Cubic(0.2, 0.8, 0.2, 1),
                    builder: (_, s, child) => Transform.scale(scale: s, child: child),
                    child: StatusChip(getIt<TeamCubit>().state.byCode(c)?.name ?? c, tone: ChipTone.navy),
                  ),
              ],
            ),
    );
  }
}

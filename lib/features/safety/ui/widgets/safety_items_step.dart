import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_state.dart';
import 'package:hr/features/safety/ui/widgets/person_items_card.dart';

/// Step 2: up to 3 items per person.
class SafetyItemsStep extends StatelessWidget {
  final SafetyState state;

  const SafetyItemsStep({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Text(l.itemsNeeded, style: AppTextStyle.font16W700),
        SizedBox(height: 2.h),
        Text(l.itemsNeededSub, style: AppTextStyle.label),
        SizedBox(height: 10.h),
        for (final c in state.selected) PersonItemsCard(code: c, state: state),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Text(l.recentWarnHint, textAlign: TextAlign.center, style: AppTextStyle.label),
        ),
      ],
    );
  }
}

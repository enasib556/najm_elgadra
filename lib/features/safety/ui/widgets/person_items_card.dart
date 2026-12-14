import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/safety/data/model/safety_group.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_cubit.dart';
import 'package:hr/features/safety/logic/safety_cubit/safety_state.dart';
import 'package:hr/features/safety/ui/widgets/item_group_chips.dart';
import 'package:hr/features/safety/ui/widgets/person_head.dart';
import 'package:hr/features/safety/ui/widgets/variant_row.dart';

/// One person's item picker: picked chips (✕ removes), groups, variants.
class PersonItemsCard extends StatelessWidget {
  final String code;
  final SafetyState state;

  const PersonItemsCard({super.key, required this.code, required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<SafetyCubit>();
    final picks = state.picksOf(code);
    final open = state.open[code];
    final group = open == null ? null : SafetyCatalog.byName(open);
    void limit(bool ok) => ok ? null : AppToast.show(context, l.maxItems);
    return AppCard(
      radius: 16,
      padding: EdgeInsets.all(12.r),
      margin: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: PersonHead(code: code)),
              StatusChip(
                l.pickCount(picks.length),
                tone: picks.length == SafetyCubit.maxItems ? ChipTone.navy : ChipTone.neutral,
              ),
            ],
          ),
          if (picks.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Wrap(
                spacing: 6.w,
                runSpacing: 6.h,
                children: [
                  for (final p in picks)
                    GestureDetector(
                      onTap: () => cubit.remove(code, p),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
                        decoration: BoxDecoration(color: AppColor.navy, borderRadius: BorderRadius.circular(10.r)),
                        child: Text(
                          '${SafetyCatalog.label(p, VariablesCache.languageCode ?? 'ar')}  ✕',
                          style: AppTextStyle.font12W600.copyWith(color: AppColor.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ItemGroupChips(person: code, picks: picks, open: open, onTap: (g) => limit(cubit.tapGroup(code, g))),
          if (group?.variants != null) VariantRow(group: group!, onPick: (i) => limit(cubit.pickVariant(code, i))),
        ],
      ),
    );
  }
}

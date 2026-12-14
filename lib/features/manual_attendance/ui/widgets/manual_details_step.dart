import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/choice_chips.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';
import 'package:hr/core/widgets/form/segmented_tabs.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/core/widgets/form/time_box.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_cubit.dart';
import 'package:hr/features/manual_attendance/logic/manual_cubit/manual_state.dart';

/// Step 2: site, movement type, date and time, reason, notes.
class ManualDetailsStep extends StatelessWidget {
  final ManualState state;

  const ManualDetailsStep({super.key, required this.state});

  /// Labels for [ManualCubit.reasons], same order.
  static List<String> reasons(BuildContext c) {
    final l = c.l10n;
    return [
      l.rsPhone,
      l.rsNoNet,
      l.rsGps,
      l.rsNoSmart,
      l.rsWindow,
      l.rsExternal,
      l.rsTraining,
      l.rsPermission,
      l.catOther,
    ];
  }

  static List<String> types(BuildContext c) => [c.l10n.mvIn, c.l10n.mvOut, c.l10n.mvBoth];

  /// Site name for [id] in the current language.
  static String siteName(BuildContext c, String? id) {
    final p = c.read<SessionCubit>().state.user?.projects ?? const [];
    final lang = VariablesCache.languageCode ?? 'ar';
    return p.where((x) => x.id == id).firstOrNull?.label(lang) ?? c.l10n.chooseSite;
  }

  Future<void> _site(BuildContext context) async {
    final cubit = context.read<ManualCubit>();
    final lang = VariablesCache.languageCode ?? 'ar';
    final p = context.read<SessionCubit>().state.user?.projects ?? const [];
    final i = await pickOption(
      context,
      title: context.l10n.chooseSite,
      options: [for (final x in p) x.label(lang)],
      selected: p.indexWhere((x) => x.id == state.projectId),
      search: true,
    );
    if (i != null) cubit.setProject(p[i].id);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cubit = context.read<ManualCubit>();
    return ListView(
      padding: EdgeInsets.fromLTRB(18.w, 4.h, 18.w, 20.h),
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Text(l.movementDetails, style: AppTextStyle.font16W700),
        ),
        FieldLabel(
          label: l.siteLabel,
          child: SelectBox(
            text: siteName(context, state.projectId),
            placeholder: state.projectId == null,
            onTap: () => _site(context),
          ),
        ),
        FieldLabel(
          label: l.movementType,
          child: SegmentedTabs(labels: types(context), selected: state.type, onChanged: cubit.setType),
        ),
        FieldLabel(
          label: l.dateTime,
          child: Row(
            children: [
              Expanded(
                child: DateBox(
                  value: state.day,
                  first: DateTime.now().subtract(const Duration(days: 30)),
                  last: DateTime.now(),
                  fontSize: 13.5,
                  onChanged: cubit.setDay,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: TimeBox(
                  value: state.needsIn ? state.inTime : state.outTime,
                  onChanged: state.needsIn ? cubit.setIn : cubit.setOut,
                ),
              ),
            ],
          ),
        ),
        if (state.type == 2)
          FieldLabel(
            label: l.checkOutTime,
            child: TimeBox(value: state.outTime, onChanged: cubit.setOut),
          ),
        FieldLabel(
          label: l.reasonLabel,
          child: ChoiceChips(options: reasons(context), selected: state.reason, onChanged: cubit.setReason),
        ),
        FieldLabel(
          label: l.notesOptional,
          child: AppTextField(hint: l.manualNotesHint, initialValue: state.notes, onChanged: cubit.setNotes),
        ),
      ],
    );
  }
}

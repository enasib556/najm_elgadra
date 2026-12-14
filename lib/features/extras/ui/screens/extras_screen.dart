import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/form/segmented_tabs.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_cubit.dart';
import 'package:hr/features/extras/logic/extras_cubit/extras_state.dart';
import 'package:hr/features/extras/ui/widgets/extras_employee_tile.dart';
import 'package:hr/features/extras/ui/widgets/site_sheet.dart';
import 'package:hr/features/extras/ui/widgets/submit_extras.dart';
import 'package:hr/features/team/logic/team_cubit/team_cubit.dart';

/// M32–M36: submit Friday / occasion / hours extras.
class ExtrasScreen extends StatelessWidget {
  const ExtrasScreen({super.key});

  Future<void> _pickSite(BuildContext context, String? current) async {
    final cubit = context.read<ExtrasCubit>();
    final s = await showAppSheet<String>(context, (_) => SiteSheet(current: current));
    if (s != null) cubit.setSite(s);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final team = context.watch<TeamCubit>().state;
    final mine = team.myCodes;
    final list = {
      for (final e in [...team.mine, ...team.all]) e.code: e,
    }.values.toList()..sort((a, b) => (mine.contains(b.code) ? 1 : 0) - (mine.contains(a.code) ? 1 : 0));
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: BlocBuilder<ExtrasCubit, ExtrasState>(
        builder: (context, s) {
          final q = context.watch<SearchCubit>();
          final cubit = context.read<ExtrasCubit>();
          final sites = context.read<SessionCubit>().state.user?.projects ?? const [];
          final siteName = sites.where((p) => p.id == s.site).firstOrNull?.label(context.lang);
          final kind = '${[l.segFriday, l.segOccasion, l.segHours][s.mode]} ${Fmt.dayMonth(s.day)}';
          final count =
              l.employeesSelected(s.selected.length) +
              (s.mode == 2 ? l.totalHours(s.totalHours.toStringAsFixed(s.totalHours % 1 == 0 ? 0 : 1)) : '');
          return Scaffold(
            body: ScreenBody(
              children: [
                ScreenTopBar(title: l.tileExtras),
                SegmentedTabs(
                  labels: [l.segFriday, l.segOccasion, l.segHours],
                  selected: s.mode,
                  onChanged: cubit.setMode,
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: FieldLabel(
                        label: l.dayLabel,
                        bottom: 6,
                        child: DateBox(
                          value: s.day,
                          first: DateTime.now().subtract(const Duration(days: 30)),
                          last: DateTime.now().add(const Duration(days: 30)),
                          fontSize: 13,
                          onChanged: cubit.setDay,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: FieldLabel(
                        label: l.siteLabel,
                        bottom: 6,
                        child: SelectBox(
                          text: siteName ?? l.chooseSite,
                          placeholder: s.site == null,
                          icon: AssetsManager.pin,
                          onTap: () => _pickSite(context, s.site),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(2.w, 12.h, 2.w, 8.h),
                  child: Row(
                    children: [
                      Expanded(child: Text(count, style: AppTextStyle.font14W700)),
                      GestureDetector(
                        onTap: cubit.selectTeam,
                        child: Text(l.selectMyTeam, style: AppTextStyle.font12_5W600.copyWith(color: AppColor.red)),
                      ),
                    ],
                  ),
                ),
                SearchField(hint: l.searchHint, onChanged: q.set),
                for (final e in list)
                  if (q.hit([e.name, e.nameEn, e.code, e.job]))
                    ExtrasEmployeeTile(e: e, state: s, inTeam: mine.contains(e.code)),
                SizedBox(height: 4.h),
                InfoNote(l.extrasNote),
                CustomButton(
                  label: s.site == null ? l.chooseSiteFirst : l.submitExtras(s.selected.length),
                  loading: s.sending,
                  onPressed: s.canSend ? () => submitExtras(context, kind: kind, site: siteName ?? '') : null,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

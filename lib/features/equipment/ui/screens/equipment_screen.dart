import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/features/equipment/data/model/equipment.dart';
import 'package:hr/features/extras/ui/widgets/site_sheet.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/time_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/core/widgets/layout/section_title.dart';
import 'package:hr/features/equipment/logic/equipment_cubit/equipment_cubit.dart';
import 'package:hr/features/equipment/ui/widgets/equipment_card.dart';

/// M45: equipment on a site — report faults, release, load new.
class EquipmentScreen extends StatelessWidget {
  const EquipmentScreen({super.key});

  /// Shows [ok] on success, or the server message.
  Future<void> _run(BuildContext context, Future<ApiResult<void>> call, String Function() ok) async {
    final r = await call;
    if (!context.mounted) return;
    r.when(
      success: (_) => AppToast.show(context, ok(), success: true),
      failure: (f) => AppToast.show(context, f.getAllError()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sites = context.read<SessionCubit>().state.user?.projects ?? const [];
    final now = DateTime.now();
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: BlocBuilder<EquipmentCubit, EquipmentState>(
        builder: (context, s) {
          final cubit = context.read<EquipmentCubit>();
          final q = context.watch<SearchCubit>();
          bool hit(Equipment e) => q.hit([e.name, e.code]);
          final siteName = sites.where((p) => p.id == s.site).firstOrNull?.label(context.lang) ?? '';
          Widget empty(String t) => Padding(
            padding: EdgeInsets.all(10.r),
            child: Text(t, textAlign: TextAlign.center, style: AppTextStyle.label),
          );
          return Scaffold(
            body: ScreenBody(
              children: [
                ScreenTopBar(title: l.equipTitle),
                FieldLabel(
                  label: l.pickSiteStep,
                  child: SelectBox(
                    text: siteName.isEmpty ? l.chooseSite : siteName,
                    placeholder: siteName.isEmpty,
                    icon: AssetsManager.pin,
                    onTap: () async {
                      final id = await showAppSheet<String>(context, (_) => SiteSheet(current: s.site));
                      if (id != null) cubit.setSite(id);
                    },
                  ),
                ),
                SearchField(hint: l.searchEquip, onChanged: q.set),
                AsyncView(
                  loading: s.loading,
                  error: s.error,
                  empty: s.items.isEmpty,
                  onRetry: cubit.load,
                  builder: (_) => Column(
                    children: [
                      SectionTitle(l.onSiteNow),
                      if (s.onSite.isEmpty) empty(l.noEquipOnSite),
                      for (final e in s.onSite.where(hit))
                        EquipmentCard(
                          e: e,
                          onFault: () => _run(context, cubit.toggleDown(e), () => e.down ? l.fixedToast : l.faultToast),
                          onRelease: () => _run(context, cubit.release(e), () => l.releasedToast),
                        ),
                      SectionTitle(l.loadNewStep),
                      if (s.free.isEmpty) empty(l.allEquipLoaded),
                      for (final e in s.free.where(hit))
                        EquipmentCard(
                          e: e,
                          selected: s.selected.contains(e.id),
                          onSelect: () => cubit.toggleSelect(e.id),
                        ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: FieldLabel(
                        label: l.fromDate,
                        child: DateBox(
                          value: s.from,
                          first: now.subtract(const Duration(days: 30)),
                          last: now.add(const Duration(days: 90)),
                          onChanged: cubit.setFrom,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: FieldLabel(
                        label: l.timeLabel,
                        child: TimeBox(value: TimeOfDay.fromDateTime(s.from), onChanged: cubit.setTime),
                      ),
                    ),
                  ],
                ),
                CustomButton(
                  label: s.selected.isEmpty ? l.chooseEquipFirst : l.loadButton(s.selected.length, siteName),
                  loading: s.sending,
                  onPressed: s.selected.isEmpty || s.site == null
                      ? null
                      : () {
                          final n = s.selected.length;
                          _run(context, cubit.assign(), () {
                            final ok = l.loadedToast(n - cubit.skipped.length, siteName);
                            return cubit.skipped.isEmpty ? ok : '$ok\n${l.equipSkipped(cubit.skipped.join('، '))}';
                          });
                        },
                ),
                SizedBox(height: 12.h),
                InfoNote(l.equipNote),
              ],
            ),
          );
        },
      ),
    );
  }
}

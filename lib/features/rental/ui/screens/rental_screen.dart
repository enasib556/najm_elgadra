import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/search_cubit/search_cubit.dart';
import 'package:hr/core/widgets/form/search_field.dart';
import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/extras/ui/widgets/site_sheet.dart';
import 'package:hr/features/rental/logic/rental_cubit/rental_cubit.dart';
import 'package:hr/features/rental/ui/widgets/range_calendar_sheet.dart';
import 'package:hr/features/rental/ui/widgets/rental_period_bar.dart';
import 'package:hr/features/rental/ui/widgets/rental_worker_tile.dart';

/// M37–M39: rental workers attendance for a date range.
class RentalScreen extends StatelessWidget {
  final bool embedded;

  const RentalScreen({super.key, required this.embedded});

  void _openCalendar(BuildContext context) {
    final cubit = context.read<RentalCubit>()..openCalendar();
    showAppSheet(context, (_) => BlocProvider.value(value: cubit, child: const RangeCalendarSheet()));
  }

  Future<void> _pickSite(BuildContext context, String? current) async {
    final cubit = context.read<RentalCubit>();
    final id = await showAppSheet<String>(context, (_) => SiteSheet(current: current));
    if (id != null) cubit.setSite(id);
  }

  Future<void> _submit(BuildContext context, RentalState s) async {
    final l = context.l10n;
    final r = await context.read<RentalCubit>().submit();
    if (!context.mounted) return;
    r.when(
      success: (_) => AppToast.show(context, l.rentalSentToast('${s.start}–${s.end}/${s.month.month}'), success: true),
      failure: (f) => AppToast.show(context, f.getAllError()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return BlocProvider(
      create: (_) => SearchCubit(),
      child: BlocBuilder<RentalCubit, RentalState>(
        builder: (context, s) {
          final cubit = context.read<RentalCubit>();
          final sites = context.read<SessionCubit>().state.user?.projects ?? const [];
          final siteName = sites.where((p) => p.id == s.projectId).firstOrNull?.label(context.lang);
          final body = ScreenBody(
            bottom: embedded ? 110 : 30,
            children: [
              ScreenTopBar(title: l.tileRental, showBack: !embedded),
              FieldLabel(
                label: l.siteLabel,
                child: SelectBox(
                  text: siteName ?? l.chooseSite,
                  placeholder: siteName == null,
                  onTap: () => _pickSite(context, s.projectId),
                ),
              ),
              RentalPeriodBar(state: s, onChange: () => _openCalendar(context)),
              Padding(
                padding: EdgeInsets.fromLTRB(2.w, 6.h, 2.w, 8.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.presentOf(s.presentCount, s.workers.length, s.presentCount * s.days),
                        style: AppTextStyle.font14W700,
                      ),
                    ),
                    GestureDetector(
                      onTap: cubit.selectAll,
                      child: Text(l.selectAll, style: AppTextStyle.font12_5W600.copyWith(color: AppColor.red)),
                    ),
                  ],
                ),
              ),
              SearchField(hint: l.searchHint, onChanged: context.read<SearchCubit>().set),
              AsyncView(
                loading: s.loading,
                error: s.error,
                empty: s.workers.isEmpty,
                onRetry: cubit.load,
                builder: (c) => Column(
                  children: [
                    for (var i = 0; i < s.workers.length; i++)
                      if (c.watch<SearchCubit>().hit([s.workers[i].name, s.workers[i].job]))
                        RentalWorkerTile(
                          worker: s.workers[i],
                          days: s.days,
                          dup: s.dupIn(s.workers[i]),
                          onToggle: () {
                            final w = s.workers[i];
                            if (cubit.toggle(i)) return;
                            final d = s.dupIn(w);
                            AppToast.show(context, d != null ? l.dupToast(w.dupSite ?? '', d) : l.rentalPendingToast);
                          },
                        ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              CustomButton(
                label: l.submitRental,
                loading: s.sending,
                onPressed: s.canSend ? () => _submit(context, s) : null,
              ),
            ],
          );
          return embedded ? body : Scaffold(body: body);
        },
      ),
    );
  }
}

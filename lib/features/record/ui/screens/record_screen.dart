import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/selection_cubit/selection_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/routing/routes.dart';
import 'package:hr/core/widgets/feedback/async_view.dart';
import 'package:hr/core/widgets/feedback/fade_up.dart';
import 'package:hr/core/widgets/form/filter_bar.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/record/data/model/attendance_record.dart';
import 'package:hr/features/record/logic/record_cubit.dart';
import 'package:hr/features/record/ui/widgets/month_picker_chip.dart';
import 'package:hr/features/record/ui/widgets/record_row.dart';
import 'package:hr/features/record/ui/widgets/record_stats.dart';

/// M12: month stats, filter chips and attendance rows (tap → correction).
class RecordScreen extends StatelessWidget {
  const RecordScreen({super.key});

  static bool _match(AttendanceRecord r, int filter) => switch (filter) {
    1 => r.kind == RecordKind.app,
    2 => r.kind == RecordKind.manual,
    3 => r.kind == RecordKind.correction,
    4 => r.late,
    _ => true,
  };

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SelectionCubit()),
        BlocProvider(create: (_) => getIt<RecordCubit>()..load()),
      ],
      child: const _RecordView(),
    );
  }
}

class _RecordView extends StatelessWidget {
  const _RecordView();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final filter = context.watch<SelectionCubit>().state;
    final s = context.watch<RecordCubit>().state;
    final cubit = context.read<RecordCubit>();
    final rows = (s.data?.items ?? const <AttendanceRecord>[]).where((r) => RecordScreen._match(r, filter)).toList();
    return ScreenBody(
      bottom: 110,
      onRefresh: cubit.load,
      children: [
        ScreenTopBar(
          title: l.recordTitle,
          showBack: false,
          trailing: MonthPickerChip(month: s.month, onChanged: cubit.load),
        ),
        RecordStats(data: s.data),
        FilterBar(
          labels: [l.filterAll, l.kindApp, l.kindManual, l.kindCorrection, l.statLate],
          selected: filter,
          onChanged: context.read<SelectionCubit>().select,
        ),
        AsyncView(
          loading: s.loading,
          error: s.error,
          empty: rows.isEmpty,
          onRetry: cubit.load,
          builder: (_) => Column(
            children: [
              for (var i = 0; i < rows.length; i++)
                FadeUp(
                  key: ValueKey('$filter-${rows[i].dayKey}'),
                  delay: Duration(milliseconds: i.clamp(0, 8) * 50),
                  child: RecordRow(
                    record: rows[i],
                    onTap: () => context.pushNamed(Routes.correctionScreen, arguments: rows[i].day),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

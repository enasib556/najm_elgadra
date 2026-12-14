import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/option_sheet.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/core/widgets/form/time_box.dart';

/// The corrected value: in / out time, both times, or the right site.
class CorrectionValue {
  TimeOfDay inTime = const TimeOfDay(hour: 8, minute: 0);
  TimeOfDay outTime = const TimeOfDay(hour: 17, minute: 0);
  String? projectId;

  /// Check-in already on the record (a missing out after it may be next day).
  DateTime? recordIn;

  bool ready(int type) => type != 3 || projectId != null;

  static DateTime _at(DateTime d, TimeOfDay t) => DateTime(d.year, d.month, d.day, t.hour, t.minute);

  DateTime? checkIn(DateTime day, int type) => type == 1 || type == 2 ? _at(day, inTime) : null;

  /// An out time before the in time belongs to the next day (night shift).
  DateTime? checkOut(DateTime day, int type) {
    if (type != 0 && type != 2) return null;
    final out = _at(day, outTime);
    final start = type == 2 ? _at(day, inTime) : recordIn;
    return start != null && !out.isAfter(start) ? out.add(const Duration(days: 1)) : out;
  }
}

class CorrectionValueField extends StatelessWidget {
  final int type;
  final CorrectionValue value;
  final VoidCallback onChanged;

  const CorrectionValueField({super.key, required this.type, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    TimeBox box(TimeOfDay v, void Function(TimeOfDay) set) => TimeBox(
      value: v,
      onChanged: (t) {
        set(t);
        onChanged();
      },
    );
    return switch (type) {
      0 => FieldLabel(label: l.corrOutTime, child: box(value.outTime, (t) => value.outTime = t)),
      1 => FieldLabel(label: l.corrInTime, child: box(value.inTime, (t) => value.inTime = t)),
      2 => FieldLabel(
        label: l.corrTime,
        child: Row(
          children: [
            Expanded(child: box(value.inTime, (t) => value.inTime = t)),
            SizedBox(width: 10.w),
            Expanded(child: box(value.outTime, (t) => value.outTime = t)),
          ],
        ),
      ),
      _ => FieldLabel(label: l.corrSite, child: _site(context)),
    };
  }

  Widget _site(BuildContext context) {
    final p = context.read<SessionCubit>().state.user?.projects ?? const [];
    final cur = p.where((x) => x.id == value.projectId).firstOrNull;
    return SelectBox(
      text: cur?.label(context.lang) ?? context.l10n.chooseSite,
      placeholder: cur == null,
      onTap: () async {
        final i = await pickOption(
          context,
          title: context.l10n.chooseSite,
          options: [for (final x in p) x.label(context.lang)],
        );
        if (i == null) return;
        value.projectId = p[i].id;
        onChanged();
      },
    );
  }
}

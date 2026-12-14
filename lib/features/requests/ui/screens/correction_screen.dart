import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/approval_card.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/attach_field.dart';
import 'package:hr/core/widgets/form/choice_chips.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/record/data/model/attendance_record.dart';
import 'package:hr/features/record/data/record_repo.dart';
import 'package:hr/features/requests/ui/widgets/forms/correction_value.dart';
import 'package:hr/features/requests/ui/widgets/forms/current_record_card.dart';
import 'package:hr/features/requests/ui/widgets/forms/submit_request.dart';

/// M15: punch correction form → `POST me/requests/correction`.
class CorrectionScreen extends StatefulWidget {
  /// Day to correct (from the attendance record), else yesterday.
  final DateTime? day;

  const CorrectionScreen({super.key, this.day});

  static const types = ['missing_checkout', 'missing_checkin', 'wrong_time', 'wrong_project'];

  @override
  State<CorrectionScreen> createState() => _CorrectionScreenState();
}

class _CorrectionScreenState extends State<CorrectionScreen> {
  int _type = 0;
  late DateTime _day = widget.day ?? DateUtils.dateOnly(DateTime.now().subtract(const Duration(days: 1)));
  AttendanceRecord? _record;
  bool _loading = true;
  final _value = CorrectionValue();
  String _reason = '';
  List<XFile> _files = const [];
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _loadRecord();
  }

  Future<void> _loadRecord() async {
    setState(() => _loading = true);
    final r = await getIt<RecordRepo>().month(_day);
    if (!mounted) return;
    final key = Fmt.key(_day);
    setState(() {
      _loading = false;
      _record = r.when(success: (m) => m.items.where((x) => x.dayKey == key).firstOrNull, failure: (_) => null);
      _value.recordIn = _record?.checkIn;
    });
  }

  Future<void> _send(String typeLabel) async {
    setState(() => _sending = true);
    final att = await Future.wait(_files.map(CameraService.dataUrl));
    if (!mounted) return;
    await submitRequest(
      context,
      typeLabel: typeLabel,
      send: (repo) => repo.correction(
        dayKey: Fmt.key(_day),
        type: CorrectionScreen.types[_type],
        reason: _reason.trim(),
        checkInAt: _value.checkIn(_day, _type),
        checkOutAt: _value.checkOut(_day, _type),
        projectId: _type == 3 ? _value.projectId : null,
        attachments: att,
      ),
    );
    if (mounted) setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final types = [l.corrForgotOut, l.corrForgotIn, l.corrWrongTime, l.corrWrongSite];
    final now = DateTime.now();
    final ready = _reason.trim().isNotEmpty && _value.ready(_type);
    return Scaffold(
      body: ScreenBody(
        children: [
          ScreenTopBar(title: l.reqCorrection),
          CurrentRecordCard(day: _day, record: _record, loading: _loading),
          FieldLabel(
            label: l.dayLabel,
            child: DateBox(
              value: _day,
              first: now.subtract(const Duration(days: 60)),
              last: now,
              onChanged: (d) {
                setState(() => _day = d);
                _loadRecord();
              },
            ),
          ),
          FieldLabel(
            label: l.correctionType,
            child: ChoiceChips(options: types, selected: _type, onChanged: (i) => setState(() => _type = i)),
          ),
          CorrectionValueField(type: _type, value: _value, onChanged: () => setState(() {})),
          FieldLabel(
            label: l.reasonLabel,
            child: AppTextField(maxLines: 2, onChanged: (v) => setState(() => _reason = v)),
          ),
          AttachField(label: l.attachOptional, files: _files, onChanged: (f) => setState(() => _files = f)),
          ApprovalCard(title: l.approvalPath, labels: [l.stepYou, l.stepEngineer, l.stepHr]),
          CustomButton(
            label: l.sendCorrection,
            loading: _sending,
            onPressed: ready ? () => _send('${l.reqCorrection} — ${types[_type]}') : null,
          ),
        ],
      ),
    );
  }
}

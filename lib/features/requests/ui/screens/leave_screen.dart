import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/approval_card.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/attach_field.dart';
import 'package:hr/core/widgets/form/choice_chips.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/requests/ui/widgets/forms/leave_dates.dart';
import 'package:hr/features/requests/ui/widgets/forms/submit_request.dart';
import 'package:hr/features/requests/ui/widgets/forms/substitute_box.dart';
import 'package:hr/features/team/data/model/employee.dart';

/// M16: leave request form → `POST me/requests/leave`. Sick leave needs a document.
class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  static const types = ['annual', 'sick', 'emergency', 'unpaid'];

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> {
  int _type = 0;
  late DateTime _from = DateUtils.dateOnly(DateTime.now().add(const Duration(days: 1)));
  late DateTime _to = _from;
  Employee? _substitute;
  String _notes = '';
  List<XFile> _files = const [];
  bool _sending = false;

  Future<void> _send(String typeLabel) async {
    setState(() => _sending = true);
    final att = await Future.wait(_files.map(CameraService.dataUrl));
    if (!mounted) return;
    await submitRequest(
      context,
      typeLabel: typeLabel,
      send: (repo) => repo.leave(
        type: LeaveScreen.types[_type],
        from: Fmt.key(_from),
        to: Fmt.key(_to),
        // Optional: the server falls back to the leave name.
        reason: _notes.trim(),
        substituteId: _substitute?.id,
        attachments: att,
      ),
    );
    if (mounted) setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final types = [l.leaveAnnual, l.leaveSick, l.leaveEmergency, l.leaveUnpaid];
    final days = _to.difference(_from).inDays + 1;
    final ready = _type != 1 || _files.isNotEmpty;
    return Scaffold(
      body: ScreenBody(
        children: [
          ScreenTopBar(title: l.reqLeave),
          FieldLabel(
            label: l.leaveType,
            child: ChoiceChips(options: types, selected: _type, onChanged: (i) => setState(() => _type = i)),
          ),
          LeaveDates(
            from: _from,
            to: _to,
            onChanged: (f, t) => setState(() {
              _from = f;
              _to = t;
            }),
          ),
          FieldLabel(
            label: l.substitute,
            child: SubstituteBox(value: _substitute, onChanged: (e) => setState(() => _substitute = e)),
          ),
          FieldLabel(
            child: AppTextField(hint: l.notesOptional, onChanged: (v) => setState(() => _notes = v)),
          ),
          AttachField(
            label: l.attachSickDoc,
            files: _files,
            highlight: _type == 1,
            onChanged: (f) => setState(() => _files = f),
          ),
          InfoNote(l.leaveNote, tone: NoteTone.amber),
          ApprovalCard(title: l.approvalPath, labels: [l.stepYou, l.stepManager, l.stepHr]),
          CustomButton(
            label: l.sendLeave,
            loading: _sending,
            onPressed: ready ? () => _send(l.leaveItemTitle(types[_type], days)) : null,
          ),
        ],
      ),
    );
  }
}

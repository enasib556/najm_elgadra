import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/services/camera_service.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/attach_field.dart';
import 'package:hr/core/widgets/form/choice_chips.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/info_note.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/requests/ui/widgets/forms/submit_request.dart';

/// M17: free-form request to HR.
class OtherRequestScreen extends StatefulWidget {
  const OtherRequestScreen({super.key});

  @override
  State<OtherRequestScreen> createState() => _OtherRequestScreenState();
}

class _OtherRequestScreenState extends State<OtherRequestScreen> {
  final _subject = TextEditingController();
  final _details = TextEditingController();
  int _cat = 0;
  List<XFile> _files = const [];
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _subject.addListener(() => setState(() {}));
    _details.addListener(() => setState(() {}));
  }

  Future<void> _send(String category) async {
    setState(() => _sending = true);
    final att = await Future.wait(_files.map(CameraService.dataUrl));
    if (!mounted) return;
    await submitRequest(
      context,
      typeLabel: category,
      send: (repo) =>
          repo.other(category: category, title: _subject.text.trim(), details: _details.text.trim(), attachments: att),
    );
    if (mounted) setState(() => _sending = false);
  }

  @override
  void dispose() {
    _subject.dispose();
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cats = [l.catAdmin, l.catHousing, l.catTransport, l.catLetter, l.catComplaint, l.catOther];
    final ready = _subject.text.trim().isNotEmpty && _details.text.trim().isNotEmpty;
    return Scaffold(
      body: ScreenBody(
        children: [
          ScreenTopBar(title: l.reqOther),
          FieldLabel(
            label: l.categoryLabel,
            child: ChoiceChips(options: cats, selected: _cat, onChanged: (i) => setState(() => _cat = i)),
          ),
          FieldLabel(
            label: l.subjectLabel,
            child: AppTextField(controller: _subject),
          ),
          FieldLabel(
            label: l.detailsLabel,
            child: AppTextField(controller: _details, maxLines: 4),
          ),
          AttachField(label: l.attachOptional, files: _files, onChanged: (f) => setState(() => _files = f)),
          InfoNote(l.otherNote),
          CustomButton(label: l.sendRequest, loading: _sending, onPressed: ready ? () => _send(cats[_cat]) : null),
        ],
      ),
    );
  }
}

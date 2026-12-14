import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/di/dependency_injection.dart';
import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/core/widgets/form/date_box.dart';
import 'package:hr/core/widgets/form/field_label.dart';
import 'package:hr/core/widgets/form/select_box.dart';
import 'package:hr/core/widgets/layout/screen_body.dart';
import 'package:hr/core/widgets/layout/screen_top_bar.dart';
import 'package:hr/features/extras/ui/widgets/site_sheet.dart';
import 'package:hr/features/rental/data/rental_repo.dart';

/// «تعيين عامل إيجاري» for the engineer / supervisor (`POST me/rentals`).
/// The request then goes up its approval chain on the server.
class AddRentalScreen extends StatefulWidget {
  const AddRentalScreen({super.key});

  @override
  State<AddRentalScreen> createState() => _AddRentalScreenState();
}

class _AddRentalScreenState extends State<AddRentalScreen> {
  final _name = TextEditingController(), _iqama = TextEditingController();
  final _nation = TextEditingController(), _job = TextEditingController(), _rate = TextEditingController();
  String? _site;
  DateTime _start = DateUtils.dateOnly(DateTime.now());
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    final p = context.read<SessionCubit>().state.user?.projects ?? const [];
    if (p.length == 1) _site = p.first.id;
  }

  @override
  void dispose() {
    for (final c in [_name, _iqama, _nation, _job, _rate]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _send() async {
    final l = context.l10n;
    final name = _name.text.trim(), job = _job.text.trim();
    final rate = num.tryParse(_rate.text.trim());
    if (name.length < 2 || job.length < 2 || _site == null || rate == null || rate < 1) {
      return AppToast.show(context, l.rwInvalid);
    }
    setState(() => _sending = true);
    String? opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    final r = await getIt<RentalRepo>().add(
      projectId: _site!,
      name: name,
      job: job,
      dailyRate: rate,
      startKey: DateFormat('yyyy-MM-dd').format(_start),
      iqama: opt(_iqama),
      nationality: opt(_nation),
    );
    if (!mounted) return;
    setState(() => _sending = false);
    r.when(
      success: (_) {
        AppToast.show(context, l.rwSent(name), success: true);
        context.pop();
      },
      failure: (f) => AppToast.show(context, f.getAllError()),
    );
  }

  Future<void> _pickSite() async {
    final id = await showAppSheet<String>(context, (_) => SiteSheet(current: _site));
    if (id != null) setState(() => _site = id);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    final sites = context.read<SessionCubit>().state.user?.projects ?? const [];
    final siteName = sites.where((p) => p.id == _site).firstOrNull?.label(context.lang);
    Widget field(String label, TextEditingController c, [TextInputType? k]) => FieldLabel(
      label: label,
      child: AppTextField(controller: c, keyboardType: k),
    );
    return Scaffold(
      body: ScreenBody(
        children: [
          ScreenTopBar(title: l.addRentalWorker),
          field(l.rwName, _name),
          field(l.rwIqama, _iqama, TextInputType.number),
          field(l.rwNationality, _nation),
          field(l.rwJob, _job),
          FieldLabel(
            label: l.siteLabel,
            child: SelectBox(text: siteName ?? l.chooseSite, placeholder: siteName == null, onTap: _pickSite),
          ),
          field(l.rwDailyRate, _rate, const TextInputType.numberWithOptions(decimal: true)),
          FieldLabel(
            label: l.rwStart,
            child: DateBox(
              value: _start,
              first: now.subtract(const Duration(days: 30)),
              last: now.add(const Duration(days: 90)),
              onChanged: (d) => setState(() => _start = d),
            ),
          ),
          CustomButton(label: l.sendForApproval, loading: _sending, onPressed: _sending ? null : _send),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/core/widgets/form/app_text_field.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_cubit.dart';

/// M23: compose a message to management.
class ComposeBox extends StatefulWidget {
  const ComposeBox({super.key});

  @override
  State<ComposeBox> createState() => _ComposeBoxState();
}

class _ComposeBoxState extends State<ComposeBox> {
  final _subject = TextEditingController();
  final _body = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _subject.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l = context.l10n;
    final s = _subject.text.trim(), b = _body.text.trim();
    if (s.isEmpty || b.isEmpty) return AppToast.show(context, l.writeSubjectBody);
    setState(() => _sending = true);
    final err = await context.read<InboxCubit>().compose(s, b);
    if (!mounted) return;
    setState(() => _sending = false);
    AppToast.show(context, err ?? l.messageSentToAdmin, success: err == null);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppCard(
      radius: 16,
      padding: EdgeInsets.all(12.r),
      margin: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.composeTitle, style: AppTextStyle.font14W700),
          SizedBox(height: 8.h),
          AppTextField(label: l.topicLabel, hint: l.topicHint, controller: _subject),
          SizedBox(height: 8.h),
          AppTextField(hint: l.messageHint, controller: _body, maxLines: 4),
          SizedBox(height: 10.h),
          CustomButton(label: l.sendToAdmin, height: 46, loading: _sending, onPressed: _send),
        ],
      ),
    );
  }
}

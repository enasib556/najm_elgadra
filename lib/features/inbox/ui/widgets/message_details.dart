import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/app_toast.dart';
import 'package:hr/features/inbox/data/model/inbox_message.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_cubit.dart';
import 'package:hr/features/inbox/ui/widgets/chat_bubble.dart';
import 'package:hr/features/inbox/ui/widgets/reply_box.dart';

/// Expanded part of a message: body, the conversation, then a reply box
/// (circulars without a reply just get "acknowledge").
class MessageDetails extends StatelessWidget {
  final InboxMessage m;

  const MessageDetails({super.key, required this.m});

  Future<void> _send(BuildContext context, String text) async {
    final l = context.l10n;
    if (text.isEmpty) return AppToast.show(context, l.writeReplyFirst);
    final err = await context.read<InboxCubit>().reply(m.id, text);
    if (context.mounted) AppToast.show(context, err ?? l.replySentToAdmin, success: err == null);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 8.h),
          child: Text(m.body, style: AppTextStyle.font13_5W400.copyWith(color: AppColor.ink2, height: 1.8)),
        ),
        for (final line in m.thread) ChatBubble(line: line),
        // The conversation stays open: he can keep writing after a reply.
        if (m.type != MessageType.circular || m.canReply)
          ReplyBox(hint: l.replyHint, buttonLabel: l.sendReply, onSend: (t) => _send(context, t))
        else
          Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: CustomButton(
              label: l.acknowledge,
              height: 46,
              variant: ButtonVariant.soft,
              onPressed: () {
                context.read<InboxCubit>().collapse();
                AppToast.show(context, l.ackToast);
              },
            ),
          ),
      ],
    );
  }
}

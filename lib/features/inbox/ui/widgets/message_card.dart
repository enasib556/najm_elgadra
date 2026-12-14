import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/inbox/data/model/inbox_message.dart';
import 'package:hr/features/inbox/logic/inbox_cubit/inbox_cubit.dart';
import 'package:hr/features/inbox/ui/widgets/message_details.dart';

/// `.msg`: type chip, date, subject; unread = red start edge; tap expands.
class MessageCard extends StatelessWidget {
  final InboxMessage m;
  final bool open;

  const MessageCard({super.key, required this.m, required this.open});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (label, tone) = switch (m.type) {
      MessageType.mine => (l.msgMine, ChipTone.green),
      MessageType.circular => (l.msgCirc, ChipTone.amber),
      MessageType.warning => (l.msgWarn, ChipTone.red),
      MessageType.task => (l.msgTask, ChipTone.blue),
      MessageType.letter => (l.msgLetter, ChipTone.navy),
    };
    return GestureDetector(
      onTap: () => context.read<InboxCubit>().toggle(m.id),
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        decoration: BoxDecoration(
          color: AppColor.card,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: AppShadow.card,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 12.h),
              child: AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: const Cubic(0.2, 0.8, 0.2, 1),
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StatusChip(label, tone: tone),
                        Text(m.date, style: AppTextStyle.label),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Text(m.subject, style: AppTextStyle.font14_5W700),
                    if (m.due != null) Text(l.dueDate(m.due!), style: AppTextStyle.label),
                    if (open) MessageDetails(m: m),
                  ],
                ),
              ),
            ),
            if (!m.read)
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                width: 3.w,
                child: const ColoredBox(color: AppColor.red),
              ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/features/inbox/data/model/inbox_message.dart';

/// One conversation line: his on the end side (green), theirs on the start.
class ChatBubble extends StatelessWidget {
  final ChatLine line;

  const ChatBubble({super.key, required this.line});

  @override
  Widget build(BuildContext context) {
    final mine = line.mine;
    return Align(
      alignment: mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: Container(
        constraints: BoxConstraints(maxWidth: 0.72.sw),
        margin: EdgeInsets.only(top: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: mine ? AppColor.greenPale : AppColor.background,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!mine && (line.who ?? '').isNotEmpty)
              Text(line.who!, style: AppTextStyle.font12W600.copyWith(color: AppColor.muted)),
            Text(
              line.text,
              style: AppTextStyle.font13W400.copyWith(color: mine ? AppColor.greenDark : AppColor.ink2, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

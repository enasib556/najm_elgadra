import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/feedback/approval_steps.dart';

/// Card titled "approval path" holding [ApprovalSteps].
class ApprovalCard extends StatelessWidget {
  final String title;
  final List<String> labels;
  final int done;

  const ApprovalCard({super.key, required this.title, required this.labels, this.done = 1});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyle.label),
            ApprovalSteps(labels: labels, done: done),
          ],
        ),
      ),
    );
  }
}

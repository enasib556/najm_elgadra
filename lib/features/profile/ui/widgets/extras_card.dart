import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/app_card.dart';
import 'package:hr/core/widgets/status_chip.dart';
import 'package:hr/features/profile/data/model/profile_info.dart';

/// Custody items and personal documents (read only).
class ExtrasCard extends StatelessWidget {
  final ProfileExtras extras;

  const ExtrasCard({super.key, required this.extras});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (extras.custody.isEmpty && extras.documents.isEmpty) return const SizedBox.shrink();
    return AppCard(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (extras.custody.isNotEmpty) ...[
            Text(l.custodyTitle, style: AppTextStyle.font14W700),
            for (final c in extras.custody) _Line(c.name, c.serial ?? ''),
            SizedBox(height: 8.h),
          ],
          if (extras.documents.isNotEmpty) ...[
            Text(l.documentsTitle, style: AppTextStyle.font14W700),
            for (final d in extras.documents)
              _Line(
                [d.type, ?d.number].join(' • '),
                d.expiry == null ? '' : l.docExpiry(d.expiry!),
                chip: d.expired
                    ? StatusChip(l.docExpired, tone: ChipTone.red)
                    : d.daysLeft != null && d.daysLeft! <= 60
                    ? StatusChip(l.docDaysLeft(d.daysLeft!), tone: ChipTone.amber)
                    : null,
              ),
          ],
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  final String title;
  final String sub;
  final Widget? chip;

  const _Line(this.title, this.sub, {this.chip});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyle.font13_5W700),
                if (sub.isNotEmpty) Text(sub, style: AppTextStyle.label),
              ],
            ),
          ),
          ?chip,
        ],
      ),
    );
  }
}

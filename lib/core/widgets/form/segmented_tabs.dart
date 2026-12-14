import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.segm`: grey track with sliding white pill (250 ms).
class SegmentedTabs extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  const SegmentedTabs({super.key, required this.labels, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(color: AppColor.segmentTrack, borderRadius: BorderRadius.circular(13.r)),
      child: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth / labels.length;
          final rtl = Directionality.of(context) == TextDirection.rtl;
          return SizedBox(
            height: 40.h,
            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  top: 0,
                  bottom: 0,
                  width: w,
                  left: rtl ? c.maxWidth - w * (selected + 1) : w * selected,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.card,
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: AppShadow.segment,
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < labels.length; i++)
                      Expanded(child: _Tab(labels[i], i == selected, () => onChanged(i))),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String text;
  final bool on;
  final VoidCallback onTap;

  const _Tab(this.text, this.on, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: AppTextStyle.font13_5W600.copyWith(color: on ? AppColor.navyText : AppColor.ink2),
          child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}

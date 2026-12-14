import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/widgets/feedback/fade_up.dart';

/// `.tiles`: two equal columns, 10 gap; rows size to content and fade up in turn.
class TileGrid extends StatelessWidget {
  final List<Widget> children;

  const TileGrid({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += 2) {
      rows.add(
        FadeUp(
          delay: Duration(milliseconds: 60 * (i ~/ 2)),
          child: Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: children[i]),
                  SizedBox(width: 10.w),
                  Expanded(child: i + 1 < children.length ? children[i + 1] : const SizedBox()),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}

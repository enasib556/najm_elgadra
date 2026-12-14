import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// `.spin`: 20 px ring, navy head on grey track.
class LoadingSpinner extends StatelessWidget {
  final double size;
  final Color color;
  final Color? track;

  const LoadingSpinner({super.key, this.size = 20, this.color = AppColor.navy, this.track});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.r,
      height: size.r,
      child: CircularProgressIndicator(strokeWidth: 2.5, color: color, backgroundColor: track ?? AppColor.lineStrong),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// Rounded light sheet under the navy hero (`.sheet`), 14 gap between children.
class AuthSheet extends StatelessWidget {
  final List<Widget> children;

  const AuthSheet({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 844.h - 300.h),
      padding: EdgeInsets.fromLTRB(22.w, 28.h, 22.w, 20.h),
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[if (i > 0) SizedBox(height: 14.h), children[i]],
        ],
      ),
    );
  }
}

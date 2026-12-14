import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';

/// `.body`: scrollable page with 18 side padding; extra bottom room for nav/fab.
/// With [onRefresh] the page supports pull-to-refresh.
class ScreenBody extends StatelessWidget {
  final List<Widget> children;
  final double bottom;
  final ScrollController? controller;
  final Future<void> Function()? onRefresh;

  const ScreenBody({super.key, required this.children, this.bottom = 30, this.controller, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final list = ListView(
      controller: controller,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(18.w, 8.h, 18.w, bottom.h),
      children: children,
    );
    return SafeArea(
      bottom: false,
      child: onRefresh == null
          ? list
          : RefreshIndicator(onRefresh: onRefresh!, color: AppColor.red, backgroundColor: AppColor.card, child: list),
    );
  }
}

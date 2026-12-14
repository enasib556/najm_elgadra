import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// `.mmap`: tiny map tile with a geofence ring; the active one pulses (2.4 s).
class MiniSiteMap extends StatefulWidget {
  final bool active;

  const MiniSiteMap({super.key, required this.active});

  @override
  State<MiniSiteMap> createState() => _MiniSiteMapState();
}

class _MiniSiteMapState extends State<MiniSiteMap> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

  @override
  void initState() {
    super.initState();
    if (widget.active) _c.repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tint = widget.active ? AppColor.green : AppColor.red;
    return ClipRRect(
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        width: 76.r,
        height: 76.r,
        color: AppColor.mapBg,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 30.r,
              height: 8.r,
              child: const ColoredBox(color: AppColor.white),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              left: 34.r,
              width: 8.r,
              child: const ColoredBox(color: AppColor.white),
            ),
            Positioned.fill(
              child: FadeTransition(
                opacity: Tween<double>(begin: 1, end: widget.active ? .55 : 1).animate(_c),
                child: Container(
                  margin: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: tint.withValues(alpha: .14),
                    border: Border.all(color: tint, width: 1.5),
                  ),
                ),
              ),
            ),
            Center(child: AppIcon(AssetsManager.starFill, size: 18, color: AppColor.navyText)),
          ],
        ),
      ),
    );
  }
}

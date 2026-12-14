import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';

/// `.toast`: navy card sliding down from the top for 2.4 s.
abstract final class AppToast {
  static OverlayEntry? _current;

  static void show(BuildContext context, String message, {bool success = false}) {
    _current?.remove();
    final entry = OverlayEntry(
      builder: (_) => _ToastView(
        message: message,
        success: success,
        onDone: () {
          _current?.remove();
          _current = null;
        },
      ),
    );
    // A navigator's own context sits above its Overlay: use its overlay then.
    final overlay = Overlay.maybeOf(context, rootOverlay: true) ?? Navigator.maybeOf(context)?.overlay;
    if (overlay == null) return;
    _current = entry;
    overlay.insert(entry);
  }
}

class _ToastView extends StatefulWidget {
  final String message;
  final bool success;
  final VoidCallback onDone;

  const _ToastView({required this.message, required this.success, required this.onDone});

  @override
  State<_ToastView> createState() => _ToastViewState();
}

class _ToastViewState extends State<_ToastView> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 450));
  late final _slide = Tween(
    begin: const Offset(0, -3),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _c, curve: const Cubic(0.2, 0.8, 0.2, 1)));

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    await _c.forward();
    await Future.delayed(const Duration(milliseconds: 2400));
    if (!mounted) return;
    await _c.reverse();
    if (mounted) widget.onDone();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: MediaQuery.paddingOf(context).top + 6.h,
      start: 16.w,
      end: 16.w,
      child: SlideTransition(
        position: _slide,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColor.navy,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: AppShadow.toast,
            ),
            child: Row(
              children: [
                if (widget.success) ...[
                  const AppIcon(AssetsManager.check, size: 18, color: AppColor.mint),
                  SizedBox(width: 10.w),
                ],
                Expanded(
                  child: Text(widget.message, style: AppTextStyle.font13_5W400.copyWith(color: AppColor.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

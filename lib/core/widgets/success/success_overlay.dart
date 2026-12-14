import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/success/confetti_layer.dart';
import 'package:hr/core/widgets/success/success_badge_view.dart';
import 'package:hr/core/widgets/success/success_data.dart';
import 'package:hr/core/widgets/success/success_info_rows.dart';

/// Timeline (ms): reveal 0–700, badge 350–950, check 800–1300,
/// title 1000, big text 1100, rows 1250, button 1500.
class SuccessOverlay extends StatefulWidget {
  final SuccessData data;

  const SuccessOverlay({super.key, required this.data});

  @override
  State<SuccessOverlay> createState() => _SuccessOverlayState();
}

class _SuccessOverlayState extends State<SuccessOverlay> with SingleTickerProviderStateMixin {
  static const _total = 2000.0;
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))..forward();

  Animation<double> _iv(double from, double len, [Curve curve = const Cubic(0.2, 0.8, 0.2, 1)]) => CurvedAnimation(
    parent: _c,
    curve: Interval(from / _total, (from + len) / _total, curve: curve),
  );

  late final _reveal = _iv(0, 700);
  late final _badge = _iv(350, 600, const Cubic(0.3, 1.6, 0.5, 1));
  late final _draw = _iv(800, 500, Curves.ease);
  late final _title = _iv(1000, 500, Curves.ease);
  late final _big = _iv(1100, 500, Curves.ease);
  late final _rows = _iv(1250, 500, Curves.ease);
  late final _btn = _iv(1500, 500, Curves.ease);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _up(Animation<double> a, Widget child) => AnimatedBuilder(
    animation: a,
    child: child,
    builder: (_, c) => Opacity(
      opacity: a.value,
      child: Transform.translate(offset: Offset(0, 10 * (1 - a.value)), child: c),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: AnimatedBuilder(
        animation: _reveal,
        builder: (_, child) => ClipPath(clipper: _CircleClip(_reveal.value), child: child),
        child: Material(
          color: AppColor.navy,
          child: Stack(
            children: [
              if (d.confetti) Positioned.fill(child: const ConfettiLayer()),
              Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 28.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SuccessBadgeView(data: d, scale: _badge, draw: _draw),
                      SizedBox(height: 30.h),
                      _up(
                        _title,
                        Text(
                          d.title,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.font24W700.copyWith(color: AppColor.white),
                        ),
                      ),
                      if (d.bigText != null)
                        _up(
                          _big,
                          Text(
                            d.bigText!,
                            style: AppTextStyle.font24W700.copyWith(color: AppColor.white, fontSize: 46.sp),
                          ),
                        ),
                      if (d.subtitle != null)
                        _up(
                          _title,
                          Padding(
                            padding: EdgeInsets.only(top: 6.h),
                            child: Text(
                              d.subtitle!,
                              textAlign: TextAlign.center,
                              style: AppTextStyle.font15W400.copyWith(color: AppColor.onNavySoft),
                            ),
                          ),
                        ),
                      SizedBox(height: 18.h),
                      _up(_rows, SuccessInfoRows(rows: d.rows)),
                      SizedBox(height: 26.h),
                      FadeTransition(
                        opacity: _btn,
                        child: CustomButton(
                          label: d.buttonLabel,
                          variant: ButtonVariant.white,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// clip-path: circle(r at 50% 80%), r from 0 to 150%.
class _CircleClip extends CustomClipper<Path> {
  final double t;

  _CircleClip(this.t);

  @override
  Path getClip(Size size) {
    final center = Offset(size.width / 2, size.height * 0.8);
    return Path()..addOval(Rect.fromCircle(center: center, radius: size.longestSide * 1.5 * t));
  }

  @override
  bool shouldReclip(_CircleClip old) => old.t != t;
}

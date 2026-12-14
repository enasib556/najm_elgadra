import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_decoration.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/list/attachment_strip.dart';

/// `.av`: gradient square with initials, or the person's [photo] when set.
class InitialsAvatar extends StatelessWidget {
  final String initials;
  final double size;
  final double radius;
  final double fontSize;
  final Gradient gradient;

  /// Avatar url from the server; falls back to the initials if it fails.
  final String? photo;

  const InitialsAvatar(
    this.initials, {
    super.key,
    this.size = 46,
    this.radius = 15,
    this.fontSize = 17,
    this.gradient = AppGradient.avatar,
    this.photo,
  });

  @override
  Widget build(BuildContext context) {
    final p = photo;
    if (p == null || p.isEmpty) return _initials();
    final url = AttachmentStrip.resolve(p);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius.r),
      child: Image.network(
        url,
        key: ValueKey(url),
        headers: AttachmentStrip.headers(url),
        width: size.r,
        height: size.r,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _initials(),
      ),
    );
  }

  Widget _initials() {
    return Container(
      width: size.r,
      height: size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(gradient: gradient, borderRadius: BorderRadius.circular(radius.r)),
      child: Text(
        initials,
        style: AppTextStyle.font17W700.copyWith(color: AppColor.white, fontSize: fontSize.sp),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/list/attachment_viewer.dart';

/// Thumbnails of a request's files (`attachments[].url`). An image opens
/// full screen; a PDF opens in the phone's viewer.
class AttachmentStrip extends StatelessWidget {
  final List<String> urls;

  const AttachmentStrip({super.key, required this.urls});

  /// Server-relative paths, and links the server built for its own
  /// `localhost` (storage `publicUrl` not set), are served from the API host.
  static String resolve(String u) {
    if (u.startsWith('data:')) return u;
    final base = Uri.parse(EndPoints.baseUrl);
    final x = Uri.tryParse(u);
    if (x == null) return u;
    if (!x.hasScheme) return base.replace(path: u.startsWith('/') ? u : '/$u', query: null).toString();
    const local = {'localhost', '127.0.0.1', '0.0.0.0', '10.0.2.2'};
    return local.contains(x.host) ? x.replace(scheme: base.scheme, host: base.host, port: base.port).toString() : u;
  }

  static Map<String, String>? headers(String u) {
    final token = VariablesCache.token;
    final same = Uri.tryParse(u)?.host == Uri.parse(EndPoints.baseUrl).host;
    return same && token != null ? {'Authorization': 'Bearer $token'} : null;
  }

  static bool _isPdf(String u) => u.toLowerCase().split('?').first.endsWith('.pdf');

  static Future<void> open(BuildContext context, String raw) async {
    final u = resolve(raw);
    if (!_isPdf(u)) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => AttachmentViewer(url: u)));
      return;
    }
    await launchUrl(Uri.parse(u), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final size = 64.r;
    Widget fileIcon() => Center(child: AppIcon(AssetsManager.doc, size: 26, color: AppColor.muted));
    Widget thumb(String raw) {
      final u = resolve(raw);
      return GestureDetector(
        onTap: () => open(context, raw),
        child: Container(
          width: size,
          height: size,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColor.background,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColor.line),
          ),
          child: _isPdf(u)
              ? fileIcon()
              : Image.network(u, headers: headers(u), fit: BoxFit.cover, errorBuilder: (_, _, _) => fileIcon()),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: Wrap(spacing: 8.w, runSpacing: 8.h, children: [for (final u in urls) thumb(u)]),
    );
  }
}

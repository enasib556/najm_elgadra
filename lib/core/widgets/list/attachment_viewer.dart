import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/feedback/loading_spinner.dart';
import 'package:hr/core/widgets/list/attachment_strip.dart';

/// Full-screen image with pinch-zoom; a file that will not load offers to
/// open it in the browser instead of showing an error box.
class AttachmentViewer extends StatelessWidget {
  final String url;

  const AttachmentViewer({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, foregroundColor: Colors.white, elevation: 0),
      body: Center(
        child: InteractiveViewer(
          maxScale: 5,
          child: Image.network(
            url,
            headers: AttachmentStrip.headers(url),
            loadingBuilder: (_, child, p) => p == null ? child : const LoadingSpinner(size: 30, color: Colors.white),
            errorBuilder: (_, _, _) => Padding(
              padding: EdgeInsets.all(24.r),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l.fileOpenFailed,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.font14W700.copyWith(color: Colors.white),
                  ),
                  SizedBox(height: 12.h),
                  TextButton(
                    onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
                    child: Text(l.openInBrowser, style: AppTextStyle.font14W700.copyWith(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

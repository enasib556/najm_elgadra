import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';
import 'package:hr/core/widgets/feedback/loading_spinner.dart';

/// Loading / error-with-retry / empty states for API-backed content.
class AsyncView extends StatelessWidget {
  final bool loading;
  final String? error;
  final bool empty;
  final VoidCallback onRetry;
  final WidgetBuilder builder;
  final String? emptyText;

  const AsyncView({
    super.key,
    required this.loading,
    required this.error,
    required this.onRetry,
    required this.builder,
    this.empty = false,
    this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    if (loading && empty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 60.h),
        child: const Center(child: LoadingSpinner(size: 28)),
      );
    }
    if (error != null && empty) return StateMessage(text: error!, onRetry: onRetry);
    if (empty) return StateMessage(text: emptyText ?? context.l10n.emptyList);
    return builder(context);
  }
}

/// Centered muted message with an optional retry button.
class StateMessage extends StatelessWidget {
  final String text;
  final VoidCallback? onRetry;

  const StateMessage({super.key, required this.text, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 48.h, horizontal: 24.w),
      child: Column(
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyle.font13W400.copyWith(color: AppColor.muted),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 14.h),
            SizedBox(
              width: 180.w,
              child: CustomButton(label: context.l10n.retry, variant: ButtonVariant.ghost, onPressed: onRetry),
            ),
          ],
        ],
      ),
    );
  }
}

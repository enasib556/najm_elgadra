import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/widgets/custom_button.dart';

/// Grey textarea + send button; [onSend] gets the trimmed text.
class ReplyBox extends StatefulWidget {
  final String hint;
  final String buttonLabel;
  final ValueChanged<String> onSend;

  const ReplyBox({super.key, required this.hint, required this.buttonLabel, required this.onSend});

  @override
  State<ReplyBox> createState() => _ReplyBoxState();
}

class _ReplyBoxState extends State<ReplyBox> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 8.h),
        TextField(
          controller: _c,
          minLines: 3,
          maxLines: 5,
          style: AppTextStyle.font14W400,
          decoration: InputDecoration(
            hintText: widget.hint,
            filled: true,
            fillColor: AppColor.background,
            contentPadding: EdgeInsets.all(10.r),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r), borderSide: BorderSide.none),
          ),
        ),
        SizedBox(height: 8.h),
        CustomButton(
          label: widget.buttonLabel,
          height: 46,
          onPressed: () {
            widget.onSend(_c.text.trim());
            _c.clear();
          },
        ),
      ],
    );
  }
}

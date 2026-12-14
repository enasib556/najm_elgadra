import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';

/// `.field`: white rounded input, inner label, navy ring on focus.
class AppTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? initialValue;
  final bool obscure;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.initialValue,
    this.obscure = false,
    this.maxLines = 1,
    this.keyboardType,
    this.textDirection,
    this.onChanged,
    this.controller,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final _focus = FocusNode();

  /// Password text hidden; the eye button flips it.
  late bool _hidden = widget.obscure;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focus.hasFocus;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColor.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: focused ? AppColor.navyText : AppColor.line, width: focused ? 2 : 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null)
            Text(widget.label!, style: AppTextStyle.font11_5W400.copyWith(color: AppColor.muted)),
          TextFormField(
            focusNode: _focus,
            controller: widget.controller,
            initialValue: widget.controller == null ? widget.initialValue : null,
            obscureText: _hidden,
            maxLines: widget.obscure ? 1 : widget.maxLines,
            minLines: 1,
            keyboardType: widget.keyboardType,
            textDirection: widget.textDirection,
            onChanged: widget.onChanged,
            style: AppTextStyle.font16W400,
            decoration: InputDecoration(
              isDense: true,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 2.h),
              hintText: widget.hint,
              hintStyle: AppTextStyle.font15W400.copyWith(color: AppColor.hint),
              suffixIconConstraints: BoxConstraints(minWidth: 40.r, minHeight: 32.r),
              suffixIcon: widget.obscure
                  ? IconButton(
                      onPressed: () => setState(() => _hidden = !_hidden),
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      tooltip: _hidden ? 'Show' : 'Hide',
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                        child: Icon(
                          _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          key: ValueKey(_hidden),
                          size: 22.r,
                          color: AppColor.muted,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

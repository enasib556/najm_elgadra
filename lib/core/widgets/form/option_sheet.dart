import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/theming/app_color.dart';
import 'package:hr/core/theming/app_text_style.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/app_icon.dart';
import 'package:hr/core/widgets/feedback/app_bottom_sheet.dart';
import 'package:hr/core/widgets/form/search_field.dart';

/// Bottom sheet listing [options]; returns the tapped index. Long lists
/// (more than 6, or [search] = true) get a search box on top.
Future<int?> pickOption(
  BuildContext context, {
  required String title,
  required List<String> options,
  int? selected,
  bool? search,
}) => showAppSheet<int>(
  context,
  (_) => _OptionList(title: title, options: options, selected: selected, search: search ?? options.length > 6),
);

class _OptionList extends StatefulWidget {
  final String title;
  final List<String> options;
  final int? selected;
  final bool search;

  const _OptionList({required this.title, required this.options, this.selected, this.search = false});

  @override
  State<_OptionList> createState() => _OptionListState();
}

class _OptionListState extends State<_OptionList> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final q = _q.trim().toLowerCase();
    final shown = [
      for (var i = 0; i < widget.options.length; i++)
        if (q.isEmpty || widget.options[i].toLowerCase().contains(q)) i,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: Text(widget.title, style: AppTextStyle.font18W700),
        ),
        if (widget.search) SearchField(hint: context.l10n.searchAny, onChanged: (v) => setState(() => _q = v)),
        for (final i in shown)
          InkWell(
            borderRadius: BorderRadius.circular(12.r),
            onTap: () => Navigator.of(context).pop(i),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 4.w),
              child: Row(
                children: [
                  Expanded(child: Text(widget.options[i], style: AppTextStyle.font14W700)),
                  if (i == widget.selected) AppIcon(AssetsManager.check, size: 18, color: AppColor.green),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

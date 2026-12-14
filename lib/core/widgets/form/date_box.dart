import 'package:flutter/material.dart';

import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/form/select_box.dart';

/// Select box that opens the date picker between [first] and [last].
class DateBox extends StatelessWidget {
  final DateTime value;
  final DateTime first;
  final DateTime last;
  final ValueChanged<DateTime> onChanged;
  final double fontSize;

  const DateBox({
    super.key,
    required this.value,
    required this.first,
    required this.last,
    required this.onChanged,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SelectBox(
      text: Fmt.dayDate(value),
      icon: AssetsManager.calendar,
      fontSize: fontSize,
      onTap: () async {
        final d = await showDatePicker(context: context, initialDate: value, firstDate: first, lastDate: last);
        if (d != null) onChanged(d);
      },
    );
  }
}

import 'package:flutter/material.dart';

import 'package:hr/core/utils/assets_manager.dart';
import 'package:hr/core/widgets/form/select_box.dart';

/// Select box that opens the time picker.
class TimeBox extends StatelessWidget {
  final TimeOfDay value;
  final ValueChanged<TimeOfDay> onChanged;

  const TimeBox({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SelectBox(
      text: value.format(context),
      icon: AssetsManager.clockHands,
      onTap: () async {
        final t = await showTimePicker(context: context, initialTime: value);
        if (t != null) onChanged(t);
      },
    );
  }
}

import 'package:flutter/material.dart';

import 'package:hr/core/helpers/extension.dart';
import 'package:hr/core/widgets/status_chip.dart';

/// Attendance status from the API (`present`, `late`, …) as a coloured chip.
class AttendanceChip extends StatelessWidget {
  final String? status;

  const AttendanceChip(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (text, tone) = switch (status) {
      'present' || 'checked_out' => (l.stPresent, ChipTone.green),
      'checked_in' => (l.stCheckedIn, ChipTone.green),
      'late' => (l.stLate, ChipTone.amber),
      'absent' => (l.stAbsent, ChipTone.red),
      'leave' => (l.stLeave, ChipTone.blue),
      'off' || 'rest' => (l.stOff, ChipTone.neutral),
      'manual' => (l.stManual, ChipTone.blue),
      _ => (l.stWaiting, ChipTone.neutral),
    };
    return StatusChip(text, tone: tone);
  }
}

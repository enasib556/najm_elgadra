import 'package:flutter/material.dart' show TimeOfDay;
import 'package:image_picker/image_picker.dart';

/// Manual attendance wizard: employees → details → proof photo → review.
class ManualState {
  final int step;
  final bool forward;

  /// Employee codes (mapped to user ids when sending).
  final Set<String> selected;
  final int type;
  final int reason;
  final String? projectId;
  final DateTime day;
  final TimeOfDay inTime;
  final TimeOfDay outTime;
  final String notes;
  final XFile? photo;
  final bool sending;

  const ManualState({
    required this.day,
    required this.inTime,
    required this.outTime,
    this.selected = const {},
    this.step = 1,
    this.forward = true,
    this.type = 0,
    this.reason = 0,
    this.projectId,
    this.notes = '',
    this.photo,
    this.sending = false,
  });

  bool get needsIn => type != 1;
  bool get needsOut => type != 0;

  bool get canNext => switch (step) {
    1 => selected.isNotEmpty,
    2 => projectId != null,
    3 => photo != null,
    _ => !sending,
  };

  ManualState copyWith({
    int? step,
    bool? forward,
    Set<String>? selected,
    int? type,
    int? reason,
    String? projectId,
    DateTime? day,
    TimeOfDay? inTime,
    TimeOfDay? outTime,
    String? notes,
    XFile? photo,
    bool? sending,
  }) => ManualState(
    step: step ?? this.step,
    forward: forward ?? this.forward,
    selected: selected ?? this.selected,
    type: type ?? this.type,
    reason: reason ?? this.reason,
    projectId: projectId ?? this.projectId,
    day: day ?? this.day,
    inTime: inTime ?? this.inTime,
    outTime: outTime ?? this.outTime,
    notes: notes ?? this.notes,
    photo: photo ?? this.photo,
    sending: sending ?? this.sending,
  );
}

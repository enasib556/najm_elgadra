import 'dart:ui';

import 'package:hr/core/services/location_service.dart';
import 'package:hr/features/punch/data/model/punch_site.dart';

/// locating → checking (server gate) → ready / outside / blocked / error;
/// submitting → done.
enum PunchStatus { locating, checking, ready, outside, blocked, error, submitting, done }

class PunchState {
  final int run;
  final PunchStatus status;
  final PunchContext? ctx;

  /// (east, north) metres of the person from the matched site.
  final Offset? offset;
  final double accuracy;
  final LocationFailure? failure;

  /// Server / network message to show.
  final String? message;
  final String? code;
  final PunchResult? result;

  /// Set while it is too early to clock out.
  final PunchWait? wait;

  const PunchState({
    this.run = 0,
    this.status = PunchStatus.locating,
    this.ctx,
    this.offset,
    this.accuracy = 0,
    this.failure,
    this.message,
    this.code,
    this.result,
    this.wait,
  });

  bool get canPunch => status == PunchStatus.ready;
  bool get resolved => status.index >= PunchStatus.ready.index;
  bool get needsDevice => code == 'DEVICE_NOT_BOUND';
  bool get isOut => ctx?.isOut ?? false;

  PunchState copyWith({PunchStatus? status, PunchContext? ctx, String? message, String? code, PunchResult? result}) =>
      PunchState(
        run: run,
        status: status ?? this.status,
        ctx: ctx ?? this.ctx,
        offset: offset,
        accuracy: accuracy,
        failure: failure,
        message: message ?? this.message,
        code: code ?? this.code,
        result: result ?? this.result,
      );
}

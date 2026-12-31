import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/services/device_binding.dart';
import 'package:hr/core/services/device_service.dart';
import 'package:hr/core/services/location_service.dart';
import 'package:hr/features/punch/data/model/punch_site.dart';
import 'package:hr/features/punch/data/repo/punch_repo.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';

/// Real GPS fix → server gate (`me/punch/context`) → punch in / out.
class PunchCubit extends Cubit<PunchState> {
  PunchCubit(this._location, this._repo, this._device, [this._binding, this._session]) : super(const PunchState()) {
    start();
  }

  final LocationService _location;
  final PunchRepo _repo;
  final DeviceService _device;
  final DeviceBinding? _binding;
  final SessionCubit? _session;
  LocationFix? _fix;
  Timer? _retry;

  Future<void> start() async {
    _retry?.cancel();
    final run = state.run + 1;
    emit(PunchState(run: run));
    final fix = await _location.current();
    if (isClosed || state.run != run) return;
    if (!fix.ok) return emit(PunchState(run: run, status: PunchStatus.error, failure: fix.failure));
    _fix = fix;
    emit(PunchState(run: run, status: PunchStatus.checking, accuracy: fix.accuracy));
    final r = await _repo.context(fix.lat!, fix.lng!);
    if (isClosed || state.run != run) return;
    r.when(
      success: (ctx) {
        _autoBind(ctx.blockedCode);
        emit(
          PunchState(
            run: run,
            status: ctx.allowed
                ? PunchStatus.ready
                : (ctx.blockedCode == 'OUTSIDE_PROJECT_RANGE' ? PunchStatus.outside : PunchStatus.blocked),
            ctx: ctx,
            offset: _offset(fix, ctx),
            accuracy: fix.accuracy,
            message: ctx.blockedMessage,
            code: ctx.blockedCode,
            wait: ctx.wait,
          ),
        );
        _retryAfter(ctx.wait);
      },
      failure: (f) => emit(
        PunchState(run: run, status: PunchStatus.error, accuracy: fix.accuracy, message: f.getAllError(), code: f.code),
      ),
    );
  }

  /// [selfie] = data URL of the photo taken just before.
  Future<void> punch(String? selfie) async {
    final fix = _fix;
    if (fix == null || !state.canPunch) return;
    emit(state.copyWith(status: PunchStatus.submitting));
    final r = await _repo.punch(
      out: state.isOut,
      lat: fix.lat!,
      lng: fix.lng!,
      accuracy: fix.accuracy,
      deviceId: await _device.id(),
      selfie: selfie,
    );
    if (isClosed) return;
    r.when(
      success: (res) => emit(state.copyWith(status: PunchStatus.done, result: res)),
      failure: (f) {
        _autoBind(f.code);
        final checks = f.errors is List && (f.errors as List).every((e) => e is Map && e.containsKey('key'))
            ? [for (final c in f.errors as List) PunchCheck.fromJson(Map<String, dynamic>.from(c))]
            : null;
        final ctx = state.ctx;
        final wait = PunchWait.from(f.code, f.errors is List ? (f.errors as List).firstOrNull : null);
        emit(
          PunchState(
            run: state.run,
            status: f.isNetwork ? PunchStatus.ready : PunchStatus.blocked,
            ctx: ctx == null || checks == null ? ctx : _withChecks(ctx, checks),
            offset: state.offset,
            accuracy: state.accuracy,
            message: f.getAllError(),
            code: f.code,
            wait: wait,
          ),
        );
        _retryAfter(wait);
      },
    );
  }

  /// Asks the gate again by itself once clocking out is allowed.
  void _retryAfter(PunchWait? wait) {
    if (wait == null) return;
    _retry = Timer(Duration(minutes: max(1, wait.remainingMinutes)), start);
  }

  @override
  Future<void> close() {
    _retry?.cancel();
    return super.close();
  }

  /// `DEVICE_NOT_BOUND`: send the device request on its own.
  void _autoBind(String? code) {
    final user = _session?.state.user;
    if (code == 'DEVICE_NOT_BOUND' && user != null) _binding?.ensure(user, force: true);
  }

  Future<void> openSettings() async {
    final f = state.failure;
    if (f != null) await _location.openSettings(f);
  }

  Offset? _offset(LocationFix fix, PunchContext ctx) {
    if (ctx.lat == null || ctx.lng == null) return null;
    final north = (fix.lat! - ctx.lat!) * 111320;
    final east = (fix.lng! - ctx.lng!) * 111320 * cos(ctx.lat! * pi / 180);
    return Offset(east, north);
  }

  PunchContext _withChecks(PunchContext c, List<PunchCheck> checks) => PunchContext(
    movement: c.movement,
    allowed: false,
    checks: checks,
    projectId: c.projectId,
    projectName: c.projectName,
    radius: c.radius,
    lat: c.lat,
    lng: c.lng,
    distance: c.distance,
  );
}

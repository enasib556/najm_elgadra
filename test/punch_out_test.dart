import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:hr/core/helpers/formatters.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';
import 'package:hr/core/services/device_service.dart';
import 'package:hr/core/services/location_service.dart';
import 'package:hr/core/widgets/camera/camera_controls.dart';
import 'package:hr/core/widgets/camera/camera_screen.dart';
import 'package:hr/features/punch/data/repo/punch_repo.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_cubit.dart';
import 'package:hr/features/punch/logic/punch_cubit/punch_state.dart';
import 'package:hr/features/punch/ui/widgets/location_status_row.dart';
import 'package:hr/features/punch/ui/widgets/punch_out_sheet.dart';
import 'package:hr/l10n/app_localizations.dart';

const _wait = {
  'message': 'لا يمكن تسجيل الانصراف قبل 15:32',
  'allowedAt': '2026-12-24T12:32:11.196Z',
  'allowedAtLabel': '15:32',
  'remainingMinutes': 42,
  'minMinutes': 60,
};

/// The answers documented by the backend for an early clock-out.
class _FakeServer implements HttpClientAdapter {
  bool early = true;
  int contexts = 0;

  @override
  Future<ResponseBody> fetch(RequestOptions o, Stream<Uint8List>? body, Future<void>? cancel) async {
    final gate = o.path == EndPoints.punchContext;
    if (gate) contexts++;
    final json = gate
        ? {
            'data': {
              'movement': 'out',
              'allowed': !early,
              if (early) 'blockedBy': {'check': 'minimumStay', 'code': 'PUNCH_OUT_TOO_SOON', ..._wait},
              'checks': [
                {'key': 'minimumStay', 'passed': !early, 'label': 'مضى وقت كافٍ على حضورك'},
              ],
            },
          }
        : {
            'success': false,
            'message': _wait['message'],
            'code': 'PUNCH_OUT_TOO_SOON',
            'errors': [
              {'field': 'checkOut', ..._wait},
            ],
          };
    return ResponseBody.fromString(
      jsonEncode(json),
      gate ? 200 : 409,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _Here extends LocationService {
  @override
  Future<LocationFix> current() async => const LocationFix.ok(24.7, 46.6, 5);
}

class _Phone extends DeviceService {
  @override
  Future<String> id() async => 'NAJM-test';
}

Widget _app(Widget child) => ScreenUtilInit(
  designSize: const Size(390, 844),
  builder: (_, _) => MaterialApp(
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: child,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initializeDateFormatting);
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  PunchCubit cubit(_FakeServer s) =>
      PunchCubit(_Here(), PunchRepo(ApiService(Dio()..httpClientAdapter = s)), _Phone());

  test('gate: too early blocks the button and carries the wait', () async {
    final c = cubit(_FakeServer());
    final s = await c.stream.firstWhere((s) => s.resolved);
    expect(s.status, PunchStatus.blocked);
    expect(s.canPunch, isFalse);
    expect(s.isOut, isTrue);
    expect(s.wait!.allowedAt!.isUtc, isFalse);
    expect(s.wait!.allowedAt!.toUtc(), DateTime.utc(2026, 12, 24, 12, 32, 11, 196));
    expect(s.wait!.remainingMinutes, 42);
    await c.close();
  });

  test('409 after the photo: blocked with the same wait', () async {
    final server = _FakeServer()..early = false;
    final c = cubit(server);
    await c.stream.firstWhere((s) => s.status == PunchStatus.ready);
    await c.punch('data:image/jpeg;base64,');
    expect(c.state.status, PunchStatus.blocked);
    expect(c.state.message, _wait['message']);
    expect(c.state.wait!.remainingMinutes, 42);
    await c.close();
  });

  testWidgets('asks the gate again by itself once the time is up', (t) async {
    final server = _FakeServer();
    late PunchCubit c;
    await t.runAsync(() async => ApiService(Dio()));
    c = cubit(server);
    await t.pump(const Duration(seconds: 1));
    expect(c.state.status, PunchStatus.blocked);
    server.early = false;
    await t.pump(const Duration(minutes: 41));
    expect(server.contexts, 1);
    await t.pump(const Duration(minutes: 2));
    await t.pump(const Duration(seconds: 1));
    expect(server.contexts, 2);
    expect(c.state.status, PunchStatus.ready);
    await c.close();
  });

  testWidgets('the row says when clocking out opens', (t) async {
    final c = cubit(_FakeServer());
    await t.pump(const Duration(seconds: 1));
    await t.pumpWidget(_app(Scaffold(body: LocationStatusRow(state: c.state, distance: ''))));
    await t.pump(const Duration(seconds: 1));
    final time = Fmt.time(DateTime.utc(2026, 12, 24, 12, 32).toLocal());
    expect(find.text('You can clock out at $time'), findsOneWidget);
    expect(find.byType(Text), findsOneWidget); // nothing that reads as time left to work
    await c.close();
  });

  testWidgets('clock-out goes on only after "yes"', (t) async {
    bool? answer;
    await t.pumpWidget(
      _app(
        Builder(
          builder: (c) => TextButton(
            onPressed: () async => answer = await confirmPunchOut(c, DateTime(2026, 12, 24, 14, 32)),
            child: const Text('go'),
          ),
        ),
      ),
    );
    for (final (button, want) in [('No, I am still working', false), ('Yes, clock out', true)]) {
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
      await t.tap(find.text(button));
      await t.pumpAndSettle();
      expect(answer, want);
    }
  });

  for (final (code, button) in [('Broken', 'Use the phone camera'), ('CameraAccessDenied', 'Open settings')]) {
    testWidgets('camera error $code offers "$button"', (t) async {
      const channel = MethodChannel('plugins.flutter.io/camera');
      final messenger = t.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (_) async => throw PlatformException(code: code));
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await t.pumpWidget(_app(const CameraScreen(selfie: true)));
      for (var i = 0; i < 5; i++) {
        await t.pump(const Duration(milliseconds: 200));
      }
      expect(find.text(button), findsOneWidget);
    });
  }

  testWidgets('the camera can always be flipped', (t) async {
    var flips = 0;
    await t.pumpWidget(
      _app(
        Scaffold(
          body: CameraControls(
            faceHint: true,
            taken: false,
            onTake: () {},
            onFlip: () => flips++,
            onRetake: () {},
            onUse: () {},
          ),
        ),
      ),
    );
    await t.pump();
    await t.tap(find.byTooltip('Switch camera'));
    expect(flips, 1);
  });
}

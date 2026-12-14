// Live checks against the real server. Skipped unless the accounts are passed:
//
// flutter test test/live_api_test.dart \
//   --dart-define=NAJM_EMP=<employee id> --dart-define=NAJM_ENG=<engineer id> \
//   --dart-define=NAJM_SUP=<supervisor id> --dart-define=NAJM_PASS=<password>
//
// Read-only except: `--dart-define=LIVE_PUNCH=true` also punches the employee.
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart' show DateUtils;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:hr/core/networking/api_logger.dart';

import 'package:hr/core/app_features/session_cubit/session_repo.dart';
import 'package:hr/core/app_features/session_cubit/user_role.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/networking/api_result.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/features/equipment/data/equipment_repo.dart';
import 'package:hr/features/home/data/repo/home_repo.dart';
import 'package:hr/features/inbox/data/repo/inbox_repo.dart';
import 'package:hr/features/notifications/data/notifications_repo.dart';
import 'package:hr/features/profile/data/repo/profile_repo.dart';
import 'package:hr/features/punch/data/repo/punch_repo.dart';
import 'package:hr/features/record/data/record_repo.dart';
import 'package:hr/features/rental/data/rental_repo.dart';
import 'package:hr/features/requests/data/repo/requests_repo.dart';
import 'package:hr/features/safety/data/safety_repo.dart';
import 'package:hr/features/schedule/data/repo/schedule_repo.dart';
import 'package:hr/features/team/data/repo/team_repo.dart';

// --dart-define, or an environment variable of the same name (PowerShell:
// `$env:NAJM_PASS = '…'`), since flutter.bat can mangle `=` in arguments.
String _env(String k, String dartDefine) => dartDefine.isNotEmpty ? dartDefine : Platform.environment[k] ?? '';
final _pass = _env('NAJM_PASS', const String.fromEnvironment('NAJM_PASS'));
final _punch = _env('LIVE_PUNCH', const String.fromEnvironment('LIVE_PUNCH')) == 'true';
final _device = _env('NAJM_DEVICE', const String.fromEnvironment('NAJM_DEVICE', defaultValue: 'LIVE-TEST'));
final _accounts = {
  UserRole.employee: _env('NAJM_EMP', const String.fromEnvironment('NAJM_EMP')),
  UserRole.engineer: _env('NAJM_ENG', const String.fromEnvironment('NAJM_ENG')),
  UserRole.supervisor: _env('NAJM_SUP', const String.fromEnvironment('NAJM_SUP')),
};


/// Unwraps a result, failing the test with the server message.
T ok<T>(ApiResult<T> r) => r.when(
  success: (d) => d,
  failure: (f) => fail('${f.statusCode} ${f.code}: ${f.getAllError()} ${f.code == 'PARSE_ERROR' ? f.errors : ''}'),
);

void main() {
  // Keep test output quiet.
  final api = ApiService(Dio())..dio.interceptors.removeWhere((i) => i is ApiLogger);
  final session = SessionRepo(api);
  setUpAll(initializeDateFormatting);
  final skip = _pass.isEmpty ? 'set NAJM_PASS (env or --dart-define) to run live tests' : null;

  for (final MapEntry(key: role, value: id) in _accounts.entries) {
    group('${role.name} (live)', skip: skip ?? (id.isEmpty ? 'no account id' : null), () {
      setUpAll(() async {
        final login = ok(await session.login(id, _pass));
        VariablesCache.token = login.token;
        expect(login.user.role, role, reason: 'role is detected from the account');
      });
      tearDownAll(() => VariablesCache.token = null);

      test('auth/me + home + schedule', () async {
        expect(ok(await session.me()).role, role);
        ok(await HomeRepo(api).getHome());
        expect(ok(await ScheduleRepo(api).getWeek()).days, isNotEmpty);
      });

      test('profile, sites, record, inbox, notifications', () async {
        ok(await ProfileRepo(api).extras());
        final sites = ok(await ProfileRepo(api).projects(lat: 24.8045, lng: 46.617));
        expect(sites.first.distance, isNotNull, reason: 'distance from the sent position');
        ok(await RecordRepo(api).month(DateTime.now()));
        ok(await InboxRepo(api).getInbox());
        ok(await InboxRepo(api).getSent());
        ok(await NotificationsRepo(api).list());
      });

      test('punch context answers with checks', () async {
        final c = ok(await PunchRepo(api).context(24.8045, 46.617));
        expect(c.checks, isNotEmpty);
      });

      test('requests list + form validation reaches the server', () async {
        final repo = RequestsRepo(api);
        ok(await repo.list());
        // Invalid on purpose: the server must answer 422 and create nothing.
        final bad = await repo.leave(type: 'x', from: '', to: '', reason: '');
        bad.when(success: (_) => fail('invalid leave accepted'), failure: (f) => expect(f.statusCode, 422));
      });

      if (role != UserRole.employee) {
        test('team (site + all)', () async {
          ok(await TeamRepo(api).getTeam());
          expect(ok(await TeamRepo(api).getTeam(scope: 'all')).items, isNotEmpty);
        });

        test('field work (read-only)', () async {
          ok(await SafetyRepo(api).catalog());
          ok(await RentalRepo(api).workers(null));
          ok(await EquipmentRepo(api).list());
        });

        // Backend fix check: dupDate must be a day on ANOTHER site, today.
        test('rentals: dupDate only for today on another site', () async {
          final me = ok(await session.me());
          final today = DateTime.now();
          for (final p in me.projects) {
            final rows = ok(await RentalRepo(api).workers(p.id));
            final stale = [
              for (final w in rows)
                if (w.dupDate != null)
                  if (w.dupSite == p.name || w.dupDay == null || !DateUtils.isSameDay(w.dupDay, today))
                    '${w.dupDate} @ ${w.dupSite}',
            ];
            expect(stale, isEmpty, reason: 'site ${p.id}: stale or same-site dupDate');
          }
        });
      }

      if (role == UserRole.employee && _punch) {
        test('real punch at the site position', () async {
          final repo = PunchRepo(api);
          final c = ok(await repo.context(24.8045, 46.617));
          if (!c.allowed) markTestSkipped('punch not allowed now: ${c.blockedCode}');
          if (!c.allowed) return;
          final r = await repo.punch(out: c.isOut, lat: 24.8045, lng: 46.617, accuracy: 8, deviceId: _device);
          ok(r);
        });
      }
    });
  }
}

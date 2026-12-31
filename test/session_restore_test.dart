import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hr/core/app_features/session_cubit/session_cubit.dart';
import 'package:hr/core/app_features/session_cubit/session_repo.dart';
import 'package:hr/core/constance/cache_variables.dart';
import 'package:hr/core/local_storage/secure_cache.dart';
import 'package:hr/core/networking/api_service.dart';
import 'package:hr/core/networking/end_points.dart';

/// Answers every call with [status]; 0 = no connection.
class _FakeServer implements HttpClientAdapter {
  int status = 200;
  void Function()? onFetch;

  @override
  Future<ResponseBody> fetch(RequestOptions o, Stream<Uint8List>? body, Future<void>? cancel) async {
    onFetch?.call();
    if (status == 0) throw DioException.connectionError(requestOptions: o, reason: 'offline');
    final data = {
      'user': {'id': 'u1', 'name': 'Test', 'role': 'engineer'},
      'permissions': ['extras:create'],
    };
    return ResponseBody.fromString(
      jsonEncode({'message': 'm$status', 'data': data}),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeServer server;
  late ApiService api;
  late List<String> kicked;

  SessionCubit freshStart() {
    VariablesCache.token = null;
    return SessionCubit(SessionRepo(api));
  }

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({StorageKeys.token: 't1'});
    server = _FakeServer();
    api = ApiService(Dio()..httpClientAdapter = server);
    kicked = [];
    ApiService.onUnauthorized = kicked.add;
    expect(await freshStart().restore(), isTrue); // a first good start
  });

  tearDown(() => ApiService.onUnauthorized = null);

  for (final status in [0, 500, 502, 530]) {
    test('status $status keeps the person signed in', () async {
      server.status = status;
      final session = freshStart();
      expect(await session.restore(), isTrue);
      expect(session.state.user!.id, 'u1');
      expect(session.state.user!.can('extras:create'), isTrue);
      expect(await SecureCache.getData(key: StorageKeys.token), 't1');
    });
  }

  test('401 ends the session and clears the stored person', () async {
    server.status = 401;
    expect(await freshStart().restore(), isFalse);
    expect(await SecureCache.getData(key: StorageKeys.token), isNull);
    expect(await SecureCache.getData(key: StorageKeys.profile), isNull);
  });

  test('401 signs out with the reason, but not for a wrong password', () async {
    server.status = 401;
    await SessionRepo(api).changePassword('a', 'b');
    expect(kicked, isEmpty);
    await SessionRepo(api).me();
    expect(kicked, ['m401']);
  });

  test('a late 401 for a replaced token is ignored', () async {
    server.status = 401;
    // Someone signs in again while the old request is still on its way.
    server.onFetch = () => VariablesCache.token = 't2';
    await expectLater(api.getData(endPoint: EndPoints.home), throwsA(isA<DioException>()));
    expect(kicked, isEmpty);
  });
}

import 'dart:convert';
import 'dart:typed_data';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/enterprise/device_attestation/android_enrollment.dart';
import 'package:mobile/open/api.dart';

const _alias = 'defguard-attestation-instance-42';
const _start = '/api/v1/enrollment/attestation/start';
const _finish = '/api/v1/enrollment/attestation/finish';
const _storage = FlutterSecureStorage();
const _challenge = {
  'challenge': {
    'session_id': 'challenge-id',
    'data': [0, 255, 128],
    'expires_at': 2000000000,
    'challenge': {'AndroidKeystore': null},
  },
};

class _Keystore extends DeviceIdentityPlugin {
  _Keystore({this.fail = false});

  final bool fail;
  Uint8List? received;
  final keys = <String>{};

  @override
  Future<List<Uint8List>> generateAttestedIdentity(
    String alias,
    Uint8List challengeData,
  ) async {
    if (fail) throw const DeviceIdentityException(.unavailable);
    expect(alias, _alias);
    received = challengeData;
    keys.add(alias);
    return [
      Uint8List.fromList([128, 0]),
      Uint8List.fromList([255]),
    ];
  }

  @override
  Future<void> deleteIdentity(String alias) async {
    keys.remove(alias);
  }
}

class _Edge implements HttpClientAdapter {
  _Edge({
    this.startStatus = 200,
    this.attestationStatus = 2,
    this.timeout = false,
  });

  final int startStatus;
  final int attestationStatus;
  final bool timeout;
  final paths = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path == '/api/v1/enrollment/start') {
      return ResponseBody.fromString(
        '{}',
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
          'set-cookie': [
            'defguard_proxy=enrollment-session; Path=/',
          ],
        },
      );
    }
    paths.add(options.uri.path);
    expect(options.method, 'POST');
    expect(options.headers['cookie'], 'defguard_proxy=enrollment-session');
    final body = jsonDecode(await utf8.decoder.bind(requestStream!).join());
    if (options.uri.path == _start) {
      expect(body, {
        'device_id': 42,
        'attestation_identity': {
          'backend': {'AndroidKeystore': null},
        },
      });
      return _json(_challenge, status: startStatus);
    }
    expect(options.uri.path, _finish);
    expect(body, {
      'device_id': 42,
      'solution': {
        'session_id': 'challenge-id',
        'result': {
          'AndroidKeystore': {
            'certificate_chain_der': [
              [128, 0],
              [255],
            ],
          },
        },
      },
    });
    expect(jsonDecode((await _storage.read(key: _alias))!), {'alias': _alias});
    if (timeout) {
      throw DioException.receiveTimeout(
        timeout: const Duration(seconds: 15),
        requestOptions: options,
      );
    }
    return _json({
      'identity_state': {
        'attestation_status': attestationStatus,
        'identity_id': 'registered-id',
      },
    });
  }

  ResponseBody _json(Object body, {int status = 200}) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  Future<void> enroll(_Edge edge, _Keystore keystore) async {
    final dio = Dio()..httpClientAdapter = edge;
    addTearDown(dio.close);
    dio.interceptors.add(CookieManager(CookieJar()));
    await dio.post('https://edge.example/api/v1/enrollment/start');
    await AndroidEnrollmentAttestation(
      api: ProxyApi.forTesting(dio),
      keystore: keystore,
      storage: _storage,
    ).run(
      Uri.parse('https://edge.example'),
      instanceUuid: 'instance',
      deviceId: 42,
    );
  }

  test(
    'sends exact challenge and chain bytes and stores the verified ID',
    () async {
      final edge = _Edge();
      final keystore = _Keystore();
      await enroll(edge, keystore);
      expect(edge.paths, [_start, _finish]);
      expect(keystore.received, [0, 255, 128]);
      expect(jsonDecode((await _storage.read(key: _alias))!), {
        'alias': _alias,
        'identity_id': 'registered-id',
      });
    },
  );

  test('older Edge does not block enrollment or generate a key', () async {
    final edge = _Edge(startStatus: 404);
    final keystore = _Keystore();
    await enroll(edge, keystore);
    expect(edge.paths, [_start]);
    expect(keystore.keys, isEmpty);
    expect(await _storage.read(key: _alias), isNull);
  });

  test('a Keystore failure does not block enrollment', () async {
    final edge = _Edge();
    await enroll(edge, _Keystore(fail: true));
    expect(edge.paths, [_start]);
    expect(await _storage.read(key: _alias), isNull);
  });

  test('an unverified response never marks the identity attested', () async {
    await enroll(_Edge(attestationStatus: 5), _Keystore());
    expect(jsonDecode((await _storage.read(key: _alias))!), {'alias': _alias});
  });

  test(
    'retains the pending key after a timeout and does not replace it',
    () async {
      final edge = _Edge(timeout: true);
      final keystore = _Keystore();
      await enroll(edge, keystore);
      expect(keystore.keys, {_alias});
      expect(jsonDecode((await _storage.read(key: _alias))!), {
        'alias': _alias,
      });
      await enroll(edge, keystore);
      expect(edge.paths, [_start, _finish]);
    },
  );
}

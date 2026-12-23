import 'dart:convert';
import 'dart:typed_data';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/enterprise/device_attestation/android_enrollment.dart';
import 'package:mobile/enterprise/device_attestation/android_identity.dart';
import 'package:mobile/open/api.dart';

const _alias = 'defguard-attestation-instance-42';
const _start = '/api/v1/enrollment/attestation/start';
const _finish = '/api/v1/enrollment/attestation/finish';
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
    this.identityId = 'registered-id',
  });

  final int startStatus;
  final int attestationStatus;
  final bool timeout;
  final String identityId;
  final requests = <RequestOptions>[];
  final bodies = <Object?>[];
  DefguardInstance? pending;
  final paths = <String>[];
  late Future<DefguardInstance> Function() storedInstance;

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
    requests.add(options);
    bodies.add(jsonDecode(await utf8.decoder.bind(requestStream!).join()));
    if (options.uri.path == _start) {
      return _json(_challenge, status: startStatus);
    }
    // Capture the row before replying. Assert outside run() so its error
    // handler cannot mistake a failed expectation for a network failure.
    pending = await storedInstance();
    if (timeout) {
      throw DioException.receiveTimeout(
        timeout: const Duration(seconds: 15),
        requestOptions: options,
      );
    }
    return _json({
      'identity_state': {
        'attestation_status': attestationStatus,
        'identity_id': identityId,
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
  late AppDatabase db;
  late DefguardInstance instance;
  late AndroidIdentityStore identities;

  Future<DefguardInstance> storedInstance() =>
      db.select(db.defguardInstances).getSingle();

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db
        .into(db.defguardInstances)
        .insert(
          DefguardInstancesCompanion.insert(
            name: 'Test instance',
            uuid: 'instance',
            url: 'https://core.example',
            deviceId: 42,
            proxyUrl: 'https://edge.example',
            username: 'test',
            enterpriseEnabled: true,
            pubKey: 'wireguard-key',
            mfaKeysStored: false,
          ),
        );
    instance = await storedInstance();
    identities = AndroidIdentityStore(db);
  });

  Future<void> enroll(_Edge edge, _Keystore keystore) async {
    final dio = Dio()..httpClientAdapter = edge;
    addTearDown(dio.close);
    dio.interceptors.add(CookieManager(CookieJar()));
    await dio.post('https://edge.example/api/v1/enrollment/start');
    edge.storedInstance = storedInstance;
    await AndroidEnrollmentAttestation(
      api: ProxyApi.forTesting(dio),
      keystore: keystore,
      identities: identities,
    ).run(Uri.parse('https://edge.example'), instance: instance);
  }

  test(
    'test_enrollment_preserves_challenge_and_chain_and_confirms_the_saved_alias',
    () async {
      final edge = _Edge();
      final keystore = _Keystore();
      await enroll(edge, keystore);
      expect(edge.paths, [_start, _finish]);
      for (final request in edge.requests) {
        expect(request.method, 'POST');
        expect(request.headers['cookie'], 'defguard_proxy=enrollment-session');
      }
      expect(edge.bodies.first, {
        'device_id': 42,
        'attestation_identity': {
          'backend': {'AndroidKeystore': null},
        },
      });
      expect(keystore.received, [0, 255, 128]);
      expect(keystore.keys, {_alias});
      expect(edge.pending!.androidIdentityAlias, _alias);
      expect(edge.pending!.androidIdentityId, isNull);
      expect(edge.bodies.last, {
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
      final saved = await storedInstance();
      expect(saved.androidIdentityAlias, _alias);
      expect(saved.androidIdentityId, 'registered-id');
    },
  );

  test('test_unsupported_start_skips_key_generation', () async {
    final edge = _Edge(startStatus: 404);
    final keystore = _Keystore();
    await enroll(edge, keystore);
    expect(edge.paths, [_start]);
    expect(keystore.received, isNull);
    expect(keystore.keys, isEmpty);
    expect((await storedInstance()).androidIdentityAlias, isNull);
  });

  test(
    'test_keystore_failure_preserves_the_instance_without_sending_finish',
    () async {
      final edge = _Edge();
      await enroll(edge, _Keystore(fail: true));
      expect(edge.paths, [_start]);
      expect((await storedInstance()).androidIdentityAlias, isNull);
    },
  );

  for (final confirmation in [false, true]) {
    test(
      confirmation
          ? 'test_failed_confirmation_write_preserves_the_pending_key'
          : 'test_failed_alias_write_deletes_the_key_before_finish',
      () async {
        // Fail just the selected write while keeping the instance readable.
        final condition = confirmation ? 'IS NOT NULL' : 'IS NULL';
        await db.customStatement('''
          CREATE TRIGGER reject_identity_write
          BEFORE UPDATE OF android_identity_alias ON defguard_instances
          WHEN NEW.android_identity_id $condition
          BEGIN
            SELECT RAISE(ABORT, 'Identity write failed');
          END
        ''');
        final edge = _Edge();
        final keystore = _Keystore();
        await enroll(edge, keystore);

        expect(keystore.received, isNotNull);
        expect(edge.paths, [_start, if (confirmation) _finish]);
        expect(keystore.keys, <String>{if (confirmation) _alias});
        final saved = await storedInstance();
        expect(saved.pubKey, instance.pubKey);
        expect(saved.androidIdentityAlias, confirmation ? _alias : null);
        expect(saved.androidIdentityId, isNull);
      },
    );
  }

  for (final (name, status, id) in [
    ('unverified_status', 5, 'registered-id'),
    ('empty_identity_id', 2, ''),
  ]) {
    test('test_finish_with_${name}_leaves_the_identity_pending', () async {
      final edge = _Edge(attestationStatus: status, identityId: id);
      final keystore = _Keystore();
      await enroll(edge, keystore);
      expect(edge.paths, [_start, _finish]);
      expect(keystore.keys, {_alias});
      final saved = await storedInstance();
      expect(saved.androidIdentityAlias, _alias);
      expect(saved.androidIdentityId, isNull);
    });
  }

  test(
    'test_finish_timeout_keeps_the_key_and_prevents_reenrollment',
    () async {
      final edge = _Edge(timeout: true);
      final keystore = _Keystore();
      await enroll(edge, keystore);
      expect(keystore.keys, {_alias});
      expect((await storedInstance()).androidIdentityAlias, _alias);
      expect((await storedInstance()).androidIdentityId, isNull);
      await enroll(edge, keystore);
      expect(edge.paths, [_start, _finish]);
    },
  );

  for (final timeout in [false, true]) {
    test(
      'test_explicit_removal_deletes_the_${timeout ? 'pending' : 'confirmed'}_key',
      () async {
        final keystore = _Keystore();
        await enroll(_Edge(timeout: timeout), keystore);
        expect(keystore.keys, {_alias});

        // The screen can still hold the instance from before enrollment.
        await identities.deleteKeyForInstance(instance, keystore: keystore);
        expect(keystore.keys, isEmpty);
      },
    );
  }

  test('test_removal_never_deletes_another_instances_key', () async {
    const other = 'defguard-attestation-other-42';
    final keystore = _Keystore()..keys.add(other);
    await identities.save(instance, other);
    await expectLater(
      identities.deleteKeyForInstance(instance, keystore: keystore),
      throwsStateError,
    );
    expect(keystore.keys, {other});
  });
}

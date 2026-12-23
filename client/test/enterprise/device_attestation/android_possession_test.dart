import 'dart:convert';
import 'dart:typed_data';

import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/db/enums.dart';
import 'package:mobile/data/mfa/mfa_transport.dart';
import 'package:mobile/data/proxy/possession.dart';
import 'package:mobile/enterprise/device_attestation/android_identity.dart';
import 'package:mobile/enterprise/postures.dart';
import 'package:mobile/open/api.dart';

const _challenge = {
  'challenge_id': 'challenge-id',
  'data': [0, 255, 128],
  'expires_at': 2000000000,
};
const _postureChallenge = {
  'preshared_key': '',
  'possession_challenge': _challenge,
};
const _mfaChallenge = {
  'outcome': {'PossessionChallenge': _challenge},
};
const _proof = {
  'identity_id': 'identity-id',
  'challenge_id': 'challenge-id',
  'result': {
    'Signature': {
      'algorithm': 2,
      'signature': [48, 255, 0],
    },
  },
};

class _Keystore extends DeviceIdentityPlugin {
  bool lost = false;
  int calls = 0;
  String? signedWith;
  Uint8List? signedData;

  @override
  Future<Uint8List> signPossession(String alias, Uint8List data) async {
    calls++;
    signedWith = alias;
    signedData = Uint8List.fromList(data);
    if (lost) {
      throw const DeviceIdentityException(IdentityErrorCode.identityLost);
    }
    return Uint8List.fromList([48, 255, 0]);
  }
}

class _Edge implements HttpClientAdapter {
  _Edge(this.responses);

  final List<Map<String, dynamic>> responses;
  final bodies = <Map<String, dynamic>>[];
  final paths = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    paths.add(options.uri.path);
    bodies.add(
      jsonDecode(await utf8.decoder.bind(requestStream!).join())
          as Map<String, dynamic>,
    );
    return ResponseBody.fromString(
      jsonEncode(responses[bodies.length - 1]),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}

  ProxyApi api() {
    final dio = Dio()..httpClientAdapter = this;
    addTearDown(dio.close);
    return ProxyApi.forTesting(dio);
  }
}

void main() {
  late AndroidIdentityStore identities;
  late DefguardInstance instance;
  late _Keystore keystore;
  late PossessionSigner signer;
  final uri = Uri.parse('https://edge.example');
  const posture = DevicePostureData(
    defguardClientVersion: '1.8.0',
    osType: 'android',
  );
  const request = PostureConnectRequest(
    locationId: 7,
    pubkey: 'wireguard-key',
    devicePostureData: posture,
    token: 'polling-token',
  );

  setUp(() async {
    final db = AppDatabase(NativeDatabase.memory());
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
    instance = await db.select(db.defguardInstances).getSingle();
    identities = AndroidIdentityStore(db);
    await identities.save(
      instance,
      identities.aliasFor(instance),
      identityId: 'identity-id',
    );
    keystore = _Keystore();
    signer = AndroidPossessionSigner(
      identities,
      instance,
      keystore: keystore,
    ).sign;
  });

  void expectProofOnlyRetry(_Edge edge, String path) {
    expect(edge.paths, [path, path]);
    expect(edge.bodies.first, isNot(contains('possession_challenge_solution')));
    expect(edge.bodies.last, {
      ...edge.bodies.first,
      'possession_challenge_solution': _proof,
    });
    expect(keystore.calls, 1);
    expect(keystore.signedWith, 'defguard-attestation-instance-42');
    expect(keystore.signedData, [0, 255, 128]);
  }

  test(
    'test_posture_returns_the_psk_after_proof',
    () async {
      final edge = _Edge([
        _postureChallenge,
        {'preshared_key': 'authorized-key'},
      ]);
      final psk = await edge.api().authorizePostureConnection(
        uri,
        request,
        signPossession: signer,
      );
      expect(psk, 'authorized-key');
      expect(edge.bodies.first['token'], request.token);
      expect(edge.bodies.first['device_posture_data'], posture.toJson());
      expectProofOnlyRetry(edge, '/api/v1/posture/connect');
    },
  );

  test(
    'test_mfa_start_preserves_method_order_across_the_proof_exchange',
    () async {
      final edge = _Edge([
        _mfaChallenge,
        {
          'outcome': {
            'Accepted': {
              'token': 'flow-token',
              'first_step': {'step_attempt_id': 'first-step'},
            },
          },
        },
      ]);
      final flow = MfaFlowProxyTransport(
        uri,
        api: edge.api(),
        signPossession: signer,
      );
      final plan = [MfaMethod.totp, MfaMethod.email];
      final pending = flow.start(
        devicePubkey: 'wireguard-key',
        networkId: 7,
        plan: plan,
        postureData: posture,
      );
      // Changing the UI selection must not change the retry for this attempt.
      plan.clear();
      final session = await pending;
      expect(session.token, 'flow-token');
      expect(session.firstStep.stepAttemptId, 'first-step');
      expect(edge.bodies.first['posture_data'], posture.toJson());
      expect(edge.bodies.first['selected_methods'], [
        MfaMethod.totp.value,
        MfaMethod.email.value,
      ]);
      expectProofOnlyRetry(edge, '/api/v1/mfa-flow/start');
    },
  );

  test('test_posture_rejects_a_psk_with_a_challenge_before_signing', () async {
    final edge = _Edge([
      {..._postureChallenge, 'preshared_key': 'unexpected-key'},
    ]);
    await expectLater(
      edge.api().authorizePostureConnection(
        uri,
        request,
        signPossession: signer,
      ),
      throwsFormatException,
    );
    expect(keystore.calls, 0);
    expect(edge.bodies, hasLength(1));
  });

  test('test_mfa_rejects_out_of_range_bytes_before_signing', () async {
    final edge = _Edge([
      {
        'outcome': {
          'PossessionChallenge': {
            ..._challenge,
            'data': [0, 256],
          },
        },
      },
    ]);
    await expectLater(
      MfaFlowProxyTransport(uri, api: edge.api(), signPossession: signer).start(
        devicePubkey: 'wireguard-key',
        networkId: 7,
        plan: [MfaMethod.totp],
        postureData: posture,
      ),
      throwsFormatException,
    );
    expect(keystore.calls, 0);
    expect(edge.bodies, hasLength(1));
  });

  test('test_lost_key_prevents_posture_retry', () async {
    keystore.lost = true;
    final edge = _Edge([_postureChallenge]);
    await expectLater(
      edge.api().authorizePostureConnection(
        uri,
        request,
        signPossession: signer,
      ),
      throwsA(isA<PossessionProofException>()),
    );
    expect(keystore.calls, 1);
    expect(edge.bodies, hasLength(1));
  });

  test('test_pending_enrollment_cannot_sign_an_mfa_challenge', () async {
    await identities.save(instance, identities.aliasFor(instance));
    final edge = _Edge([_mfaChallenge]);
    await expectLater(
      MfaFlowProxyTransport(uri, api: edge.api(), signPossession: signer).start(
        devicePubkey: 'wireguard-key',
        networkId: 7,
        plan: [MfaMethod.totp],
        postureData: posture,
      ),
      throwsA(isA<PossessionProofException>()),
    );
    expect(edge.bodies, hasLength(1));
    expect(keystore.calls, 0);
  });

  test(
    'test_second_challenge_stops_the_exchange',
    () async {
      final edge = _Edge([_postureChallenge, _postureChallenge]);
      await expectLater(
        edge.api().authorizePostureConnection(
          uri,
          request,
          signPossession: signer,
        ),
        throwsA(isA<PossessionProofException>()),
      );
      expectProofOnlyRetry(edge, '/api/v1/posture/connect');
    },
  );

  for (final psk in ['authorized-key', '']) {
    test(
      'test_posture_approval_${psk.isEmpty ? 'without' : 'with'}_a_psk_skips_keystore',
      () async {
        final edge = _Edge([
          {'preshared_key': psk},
        ]);
        expect(
          await edge.api().authorizePostureConnection(
            uri,
            request,
            signPossession: signer,
          ),
          psk,
        );
        expect(edge.bodies, hasLength(1));
        expect(keystore.calls, 0);
      },
    );
  }
}

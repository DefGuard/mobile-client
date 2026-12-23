import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';

import 'fake_edge.dart';

void main() {
  late FakeEdge edge;
  setUp(() async => edge = await FakeEdge.bind());
  tearDown(() => edge.close());

  test('start and status send the token and session', () async {
    final session = await edge.api.startDeviceVerification(edge.url, 'token');
    edge.status = (200, {...statusBody('verified'), 'resolved_at': 50});
    final status = await edge.api.deviceVerificationStatus(
      edge.url,
      'token',
      session.sessionId,
    );

    expect(session.sessionId, testSessionId);
    expect(status.outcome, VerificationOutcome.verified);
    expect(status.resolvedAt, 50);
    expect(edge.requests.map((r) => r.path), [
      '/api/v1/client/verification/start',
      '/api/v1/client/verification/status',
    ]);
    expect(edge.requests.map((r) => r.body), [
      {'token': 'token'},
      {'token': 'token', 'session_id': testSessionId},
    ]);
  });

  test('an outcome from a newer core is not final', () async {
    edge.status = (200, statusBody('postponed'));
    final status = await edge.api.deviceVerificationStatus(edge.url, 't', 1);
    expect(status.outcome, VerificationOutcome.unknown);
    expect(status.outcome.isFinal, isFalse);
  });

  test('errors are named by code, then by status', () async {
    final cases = <(int, String?, DeviceVerificationFailure, bool isTransient)>[
      (401, 'device_token_invalid', .deviceTokenInvalid, false),
      (403, 'user_inactive', .userInactive, false),
      (403, 'device_blocked', .deviceBlocked, false),
      (404, 'verification_session_not_found', .sessionNotFound, false),
      (402, 'license_required', .licenseRequired, false),
      (402, null, .licenseRequired, false),
      (400, null, .server, false),
      (429, null, .server, true),
      (502, null, .server, true),
    ];
    for (final (status, code, failure, isTransient) in cases) {
      edge.start = (status, errorBody(code));
      edge.status = (status, errorBody(code));
      for (final request in [
        () => edge.api.startDeviceVerification(edge.url, 't'),
        () => edge.api.deviceVerificationStatus(edge.url, 't', 1),
      ]) {
        await expectLater(
          request(),
          throwsA(
            isA<DeviceVerificationException>()
                .having((e) => e.failure, 'failure', failure)
                .having((e) => e.isTransient, 'isTransient', isTransient),
          ),
        );
      }
      expect(failure.userMessage, isNot(contains('raw server text')));
    }
  });

  test('an unreachable proxy is a transient network failure', () async {
    final url = edge.url;
    await edge.close();
    await expectLater(
      edge.api.startDeviceVerification(url, 't'),
      throwsA(
        isA<DeviceVerificationException>()
            .having(
              (e) => e.failure,
              'failure',
              DeviceVerificationFailure.network,
            )
            .having((e) => e.isTransient, 'isTransient', isTrue),
      ),
    );
  });

  test('an unreadable response is reported as invalid', () async {
    edge.start = (200, {'session_id': 'x'});
    await expectLater(
      edge.api.startDeviceVerification(edge.url, 't'),
      throwsA(
        isA<DeviceVerificationException>().having(
          (e) => e.failure,
          'failure',
          DeviceVerificationFailure.invalidResponse,
        ),
      ),
    );
  });
}

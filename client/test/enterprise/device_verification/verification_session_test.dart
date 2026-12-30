import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/enterprise/device_verification/verification_session.dart';

import 'fake_edge.dart';

DateTime _at(int seconds) =>
    DateTime.fromMillisecondsSinceEpoch(seconds * 1000);

VerificationSession _session(Map<String, dynamic> body) =>
    VerificationSession.fromResponse(
      DeviceVerificationStartResponse.fromJson(body),
    );

Matcher _throwsFailure(DeviceVerificationFailure failure) => throwsA(
  isA<DeviceVerificationException>().having(
    (e) => e.failure,
    'failure',
    failure,
  ),
);

void main() {
  test('codes match the RFC 6238 SHA1 vectors', () {
    final session = _session(startBody(digits: 8, period: 30));
    for (final (time, code) in [
      (59, '94287082'),
      (1111111109, '07081804'),
      (1111111111, '14050471'),
      (1234567890, '89005924'),
      (2000000000, '69279037'),
      (20000000000, '65353130'),
    ]) {
      expect(session.codeAt(_at(time)).code, code, reason: '$time');
    }
  });

  test('a code changes exactly at the period boundary', () {
    final session = _session(startBody());
    expect(session.codeAt(_at(60)), (code: '287082', validUntil: _at(120)));
    expect(session.codeAt(_at(119)).code, '287082');
    expect(session.codeAt(_at(120)), (code: '359152', validUntil: _at(180)));
  });

  test('expiry follows the wall clock', () {
    final session = _session(startBody(expiresAt: 100));
    expect(withClock(Clock.fixed(_at(99)), () => session.isExpired), isFalse);
    expect(withClock(Clock.fixed(_at(100)), () => session.isExpired), isTrue);
  });

  test('unusable parameters are rejected', () {
    expect(
      () => _session(startBody(algorithm: 'sha256')),
      _throwsFailure(.unsupportedAlgorithm),
    );
    for (final body in [
      startBody(period: 0),
      startBody(digits: 0),
      startBody(digits: 10),
      startBody(secret: ''),
      {...startBody(), 'secret': '%%%'},
    ]) {
      expect(() => _session(body), _throwsFailure(.invalidResponse));
    }
  });

  test('the secret is not printed', () {
    final body = startBody();
    expect(_session(body).toString(), isNot(contains(body['secret'])));
  });
}

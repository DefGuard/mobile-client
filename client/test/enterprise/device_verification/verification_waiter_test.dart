import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/enterprise/device_verification/verification_session.dart';
import 'package:mobile/enterprise/device_verification/verification_socket.dart';
import 'package:mobile/enterprise/device_verification/verification_waiter.dart';

import 'fake_edge.dart';

void main() {
  late FakeEdge edge;
  var token = 'token';

  setUp(() async {
    edge = await FakeEdge.bind();
    token = 'token';
  });
  tearDown(() => edge.close());

  VerificationWaiter waiter({
    int? expiresAt,
    Duration backoff = const Duration(milliseconds: 5),
  }) => VerificationWaiter(
    api: edge.api,
    proxyUrl: edge.url,
    session: VerificationSession.fromResponse(
      DeviceVerificationStartResponse.fromJson(startBody(expiresAt: expiresAt)),
    ),
    readToken: () async => token,
    openSocket: edge.openSocket,
    initialBackoff: backoff,
    maxBackoff: backoff * 2,
  );

  Matcher throwsFailure(DeviceVerificationFailure failure) => throwsA(
    isA<DeviceVerificationException>().having(
      (e) => e.failure,
      'failure',
      failure,
    ),
  );

  test('the await url keeps the proxy path and switches the scheme', () {
    for (final (proxy, expected) in [
      (
        'https://edge.example/',
        'wss://edge.example/api/v1/client/verification/await?session_id=7',
      ),
      (
        'http://127.0.0.1:8080/base',
        'ws://127.0.0.1:8080/base/api/v1/client/verification/await?session_id=7',
      ),
    ]) {
      expect(
        VerificationSocket.awaitUrl(Uri.parse(proxy), 7).toString(),
        expected,
      );
    }
  });

  test('returns the decision and keeps the token out of the url', () async {
    edge.awaitReplies.add(SendFrame.status('blocked'));
    final status = await waiter().wait();

    expect(status?.outcome, VerificationOutcome.blocked);
    expect(edge.awaitTokens, ['Bearer token']);
    expect(edge.requests.single.body, 'session_id=$testSessionId');
  });

  test('waits again after a drop and a pending frame', () async {
    edge.awaitReplies.addAll([
      DropSocket(),
      SendFrame.status('pending'),
      SendFrame.status('verified'),
    ]);
    final status = await waiter().wait();

    expect(status?.outcome, VerificationOutcome.verified);
    expect(edge.callsTo('await'), 3);
  });

  test('the status request names the reason of a refused upgrade', () async {
    edge.awaitReplies.add(RefuseUpgrade(403));
    edge.status = (403, errorBody('user_inactive'));
    await expectLater(waiter().wait(), throwsFailure(.userInactive));
    expect(edge.callsTo('await'), 1);
  });

  test('the status request finds the decision without a socket', () async {
    edge.awaitReplies.addAll([RefuseUpgrade(502), RefuseUpgrade(502)]);
    final waiting = waiter(backoff: const Duration(milliseconds: 50)).wait();
    await eventually(() => edge.callsTo('status') == 1);
    edge.status = (200, statusBody('cancelled'));

    expect((await waiting)?.outcome, VerificationOutcome.cancelled);
  });

  test('a coded error frame ends the wait', () async {
    edge.awaitReplies.add(
      SendFrame({'type': 'error', ...errorBody('device_token_invalid')}),
    );
    await expectLater(waiter().wait(), throwsFailure(.deviceTokenInvalid));
  });

  test('an error frame without a code is retried', () async {
    edge.awaitReplies.addAll([
      SendFrame({'type': 'error', ...errorBody(null)}),
      SendFrame.status('verified'),
    ]);
    expect((await waiter().wait())?.outcome, VerificationOutcome.verified);
  });

  test('an unreadable frame ends the wait', () async {
    edge.awaitReplies.add(SendFrame('not json'));
    await expectLater(waiter().wait(), throwsFailure(.invalidResponse));
  });

  test('every attempt reads the current token', () async {
    edge.awaitReplies.addAll([
      RefuseUpgrade(502),
      SendFrame.status('verified'),
    ]);
    final waiting = waiter(backoff: const Duration(milliseconds: 50)).wait();
    await eventually(() => edge.callsTo('status') == 1);
    token = 'rotated';
    await waiting;

    expect(edge.awaitTokens, ['Bearer token', 'Bearer rotated']);
  });

  test('cancel ends an open wait and a pending retry', () async {
    final open = waiter();
    final openResult = open.wait();
    await eventually(() => edge.heldSockets.length == 1);
    open.cancel();
    expect(await openResult, isNull);
    await eventually(() => edge.heldSockets.single.closeCode != null);

    edge.awaitReplies.add(RefuseUpgrade(502));
    final retrying = waiter(backoff: const Duration(minutes: 1));
    final retryResult = retrying.wait();
    await eventually(() => edge.callsTo('status') == 1);
    retrying.cancel();
    expect(await retryResult, isNull);
    expect(edge.callsTo('await'), 2);
  });

  test('recheck replaces a silent socket', () async {
    edge.awaitReplies.addAll([HoldSocket(), SendFrame.status('verified')]);
    final waiting = waiter();
    final result = waiting.wait();
    await eventually(() => edge.heldSockets.length == 1);
    waiting.recheck();

    expect((await result)?.outcome, VerificationOutcome.verified);
  });

  test('expires while the proxy stays silent or unreachable', () async {
    // the grace period leaves about a second of waiting
    final silent = waiter(expiresAt: unixNow() - 4).wait();
    expect((await silent)?.outcome, VerificationOutcome.expired);

    final unreachable = waiter(expiresAt: unixNow() - 4);
    await edge.close();
    expect((await unreachable.wait())?.outcome, VerificationOutcome.expired);
  });
}

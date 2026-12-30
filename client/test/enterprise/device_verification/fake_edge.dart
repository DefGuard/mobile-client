import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mobile/data/client_identity.dart';
import 'package:mobile/enterprise/device_verification/verification_socket.dart';
import 'package:mobile/open/api.dart';

const testSessionId = 42;
const rfcSecret = '12345678901234567890';

int unixNow() => DateTime.now().millisecondsSinceEpoch ~/ 1000;

Map<String, dynamic> startBody({
  String secret = rfcSecret,
  String algorithm = 'sha1',
  int digits = 6,
  int period = 60,
  int? expiresAt,
}) => {
  'session_id': testSessionId,
  'secret': base64Encode(utf8.encode(secret)),
  'algorithm': algorithm,
  'digits': digits,
  'period': period,
  'expires_at': expiresAt ?? unixNow() + 3600,
};

Map<String, dynamic> statusBody(String outcome) => {
  'session_id': testSessionId,
  'outcome': outcome,
  'expires_at': unixNow() + 3600,
};

Map<String, dynamic> errorBody(String? code) => {
  'error': 'raw server text',
  'code': code,
};

sealed class AwaitReply {}

class SendFrame extends AwaitReply {
  final Object frame;
  SendFrame(this.frame);
  SendFrame.status(String outcome)
    : frame = {'type': 'status', ...statusBody(outcome)};
}

class DropSocket extends AwaitReply {}

class HoldSocket extends AwaitReply {}

class RefuseUpgrade extends AwaitReply {
  final int status;
  RefuseUpgrade(this.status);
}

class FakeEdge {
  final HttpServer _server;
  final requests = <({String path, Object? body})>[];
  final awaitTokens = <String?>[];
  final heldSockets = <WebSocket>[];
  final awaitReplies = <AwaitReply>[];
  (int, Object) start = (200, startBody());
  (int, Object) status = (200, statusBody('pending'));

  FakeEdge._(this._server);

  static Future<FakeEdge> bind() async {
    final edge = FakeEdge._(
      await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
    );
    edge._server.listen(edge._handle);
    return edge;
  }

  Uri get url => Uri.parse('http://127.0.0.1:${_server.port}');

  final ProxyApi api = ProxyApi.forTesting(Dio());

  int callsTo(String action) =>
      requests.where((request) => request.path.endsWith('/$action')).length;

  VerificationSocket openSocket() => VerificationSocket(
    ClientIdentitySource(
      () async => ClientIdentity(
        version: '1.6.0',
        facts: const DevicePlatformFacts(
          kind: PlatformKind.android,
          osFamily: 'android',
          osType: 'Android',
          osName: '14',
          osVersion: '14',
        ),
      ),
    ),
  );

  Future<void> close() async {
    for (final socket in heldSockets) {
      await socket.close();
    }
    await _server.close(force: true);
  }

  Future<void> _handle(HttpRequest request) async {
    final path = request.uri.path;
    if (path.endsWith('/await')) {
      requests.add((path: path, body: request.uri.query));
      awaitTokens.add(request.headers.value('authorization'));
      final reply = awaitReplies.isEmpty
          ? HoldSocket()
          : awaitReplies.removeAt(0);
      if (reply is RefuseUpgrade) {
        return _json(request, reply.status, errorBody(null));
      }
      final socket = await WebSocketTransformer.upgrade(request);
      switch (reply) {
        case SendFrame(:final frame):
          socket.add(frame is String ? frame : jsonEncode(frame));
          await socket.close();
        case DropSocket():
          await socket.close();
        case HoldSocket():
          socket.listen((_) {});
          heldSockets.add(socket);
        case RefuseUpgrade():
      }
      return;
    }
    requests.add((
      path: path,
      body: jsonDecode(await utf8.decodeStream(request)),
    ));
    final (code, body) = path.endsWith('/start') ? start : status;
    await _json(request, code, body);
  }

  Future<void> _json(HttpRequest request, int status, Object body) async {
    request.response
      ..statusCode = status
      ..headers.contentType = ContentType.json
      ..write(jsonEncode(body));
    await request.response.close();
  }
}

Future<void> eventually(bool Function() condition) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!condition()) {
    if (DateTime.now().isAfter(deadline)) {
      throw StateError('condition not met in time');
    }
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

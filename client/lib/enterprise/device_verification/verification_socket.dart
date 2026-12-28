import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:mobile/data/client_identity.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';
import 'package:mobile/open/client_headers_interceptor.dart';

/// A single wait for the administrator's decision.
class VerificationSocket {
  static const _connectTimeout = Duration(seconds: 20);
  // intermediaries may drop idle connections
  static const _pingInterval = Duration(seconds: 20);

  final ClientIdentitySource _identity;
  final HttpClient _client = HttpClient();
  WebSocket? _socket;
  bool _closed = false;

  VerificationSocket(this._identity);

  bool get wasConnected => _socket != null;

  /// A refused upgrade is reported as [DeviceVerificationFailure.network],
  /// because dart:io drops the response body that names the reason.
  Future<DeviceVerificationStatus> wait({
    required Uri proxyUrl,
    required String token,
    required int sessionId,
  }) async {
    try {
      final identity = await _identity.get();
      final socket = await WebSocket.connect(
        awaitUrl(proxyUrl, sessionId).toString(),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          clientVersionHeader: identity.version,
          clientPlatformHeader: identity.platformHeader,
        },
        customClient: _client,
      ).timeout(_connectTimeout);
      _socket = socket;
      if (_closed) {
        unawaited(socket.close());
        throw const DeviceVerificationException(.network, detail: 'closed');
      }
      socket.pingInterval = _pingInterval;
      await for (final frame in socket) {
        if (frame is String) return _parseFrame(frame);
      }
      throw const DeviceVerificationException(
        .network,
        detail: 'connection closed without an outcome',
      );
    } on DeviceVerificationException {
      rethrow;
    } on Exception catch (e) {
      throw DeviceVerificationException(
        .network,
        statusCode: e is WebSocketException ? e.httpStatusCode : null,
        detail: 'socket failed (${e.runtimeType})',
      );
    }
  }

  void close() {
    _closed = true;
    _client.close(force: true);
    unawaited(_socket?.close());
  }

  static Uri awaitUrl(Uri proxyUrl, int sessionId) => proxyUrl.replace(
    scheme: proxyUrl.isScheme('https') ? 'wss' : 'ws',
    pathSegments: [
      ...proxyUrl.pathSegments.where((segment) => segment.isNotEmpty),
      'api',
      'v1',
      'client',
      'verification',
      'await',
    ],
    queryParameters: {'session_id': '$sessionId'},
  );

  static DeviceVerificationStatus _parseFrame(String frame) {
    try {
      final message = jsonDecode(frame) as Map<String, dynamic>;
      switch (message['type']) {
        case 'status':
          return DeviceVerificationStatus.fromJson(message);
        case 'error':
          // without a known code the proxy gave up for a reason of its own
          throw DeviceVerificationException(
            DeviceVerificationFailure.fromCode(message['code']) ?? .network,
            detail: message['error'] as String?,
          );
      }
    } on DeviceVerificationException {
      rethrow;
    } catch (e) {
      throw DeviceVerificationException(
        .invalidResponse,
        detail: 'unreadable verification frame (${e.runtimeType})',
      );
    }
    throw const DeviceVerificationException(
      .invalidResponse,
      detail: 'unknown verification frame type',
    );
  }
}

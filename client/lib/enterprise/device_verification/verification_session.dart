import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:crypto/crypto.dart';
import 'package:mobile/data/proxy/device_verification.dart';
import 'package:mobile/enterprise/device_verification/verification_error.dart';

typedef VerificationCode = ({String code, DateTime validUntil});

/// Holds the shared secret in memory only.
class VerificationSession {
  static const _maxDigits = 9;

  final int sessionId;
  final int digits;
  final Duration period;
  final DateTime expiresAt;
  final Uint8List _secret;

  const VerificationSession._({
    required this.sessionId,
    required this.digits,
    required this.period,
    required this.expiresAt,
    required this._secret,
  });

  factory VerificationSession.fromResponse(
    DeviceVerificationStartResponse response,
  ) {
    if (response.algorithm != 'sha1') {
      throw const DeviceVerificationException(.unsupportedAlgorithm);
    }
    if (response.period <= 0 ||
        response.digits <= 0 ||
        response.digits > _maxDigits) {
      throw DeviceVerificationException(
        .invalidResponse,
        detail:
            'unsupported code parameters, ${response.digits} digits every ${response.period} seconds',
      );
    }
    final Uint8List secret;
    try {
      secret = base64Decode(response.secret);
    } on FormatException {
      // the original exception quotes the secret
      throw const DeviceVerificationException(
        .invalidResponse,
        detail: 'verification secret is not valid base64',
      );
    }
    if (secret.isEmpty) {
      throw const DeviceVerificationException(
        .invalidResponse,
        detail: 'empty verification secret',
      );
    }
    return VerificationSession._(
      sessionId: response.sessionId,
      digits: response.digits,
      period: Duration(seconds: response.period),
      expiresAt: _fromUnixSeconds(response.expiresAt),
      secret: secret,
    );
  }

  bool get isExpired => !clock.now().isBefore(expiresAt);

  VerificationCode get currentCode => codeAt(clock.now());

  /// RFC 6238, has to match the code core shows to the administrator.
  VerificationCode codeAt(DateTime time) {
    final step =
        time.millisecondsSinceEpoch ~/
        Duration.millisecondsPerSecond ~/
        period.inSeconds;
    final counter = ByteData(8)..setUint64(0, step);
    final digest = Uint8List.fromList(
      Hmac(sha1, _secret).convert(counter.buffer.asUint8List()).bytes,
    );
    final offset = digest.last & 0xf;
    final truncated =
        ByteData.sublistView(digest).getUint32(offset) & 0x7fffffff;
    final code = truncated % math.pow(10, digits).toInt();
    return (
      code: code.toString().padLeft(digits, '0'),
      validUntil: _fromUnixSeconds((step + 1) * period.inSeconds),
    );
  }

  @override
  String toString() =>
      'VerificationSession($sessionId, secret: ***, expiresAt: $expiresAt)';
}

DateTime _fromUnixSeconds(int seconds) =>
    DateTime.fromMillisecondsSinceEpoch(seconds * 1000);

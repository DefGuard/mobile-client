import 'package:mobile/utils/instance_secrets.dart';

const deviceBlockedMessage =
    "Your access to all locations is currently blocked. Please contact your administrator to resolve this issue.";

enum DeviceVerificationFailure {
  network(
    "Could not reach the server. Check your connection and try again.",
  ),
  licenseRequired("Device verification requires an enterprise license."),
  deviceTokenInvalid(
    "This device is no longer registered with this instance. Add the instance again.",
  ),
  userInactive("Your account is inactive. Contact your administrator."),
  deviceBlocked(deviceBlockedMessage),
  sessionNotFound(
    "The verification session has ended. Start the verification again.",
  ),
  unsupportedAlgorithm(
    "The server uses a verification method this app does not support. Update the app.",
  ),
  missingToken(missingSecretsMessage),
  invalidResponse(_genericMessage),
  server(_genericMessage),
  unexpected(_genericMessage);

  static const _genericMessage =
      "Device verification failed. Please try again.";

  final String userMessage;

  const DeviceVerificationFailure(this.userMessage);

  bool get canRetry => switch (this) {
    network ||
    sessionNotFound ||
    invalidResponse ||
    server ||
    unexpected => true,
    licenseRequired ||
    deviceTokenInvalid ||
    userInactive ||
    deviceBlocked ||
    unsupportedAlgorithm ||
    missingToken => false,
  };

  static DeviceVerificationFailure? fromCode(Object? code) => switch (code) {
    'device_token_invalid' => deviceTokenInvalid,
    'user_inactive' => userInactive,
    'device_blocked' => deviceBlocked,
    'verification_session_not_found' => sessionNotFound,
    'license_required' => licenseRequired,
    _ => null,
  };
}

class DeviceVerificationException implements Exception {
  final DeviceVerificationFailure failure;
  final int? statusCode;
  // for logs only, may hold raw server text
  final String? detail;

  const DeviceVerificationException(
    this.failure, {
    this.statusCode,
    this.detail,
  });

  factory DeviceVerificationException.fromResponse(
    int? statusCode,
    Object? body,
  ) {
    final (code, error) = body is Map
        ? (body['code'], body['error'])
        : (null, null);
    return DeviceVerificationException(
      DeviceVerificationFailure.fromCode(code) ??
          (statusCode == 402 ? .licenseRequired : .server),
      statusCode: statusCode,
      detail: error is String ? error : null,
    );
  }

  bool get isTransient => switch (failure) {
    .network => true,
    .server => statusCode == 429 || (statusCode ?? 0) >= 500,
    _ => false,
  };

  @override
  String toString() => [
    'Device verification error: ${failure.name}',
    if (statusCode != null) 'status $statusCode',
    ?detail,
  ].join(', ');
}

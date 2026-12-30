import 'package:json_annotation/json_annotation.dart';

part 'device_verification.g.dart';

@JsonSerializable(createFactory: false)
class DeviceVerificationStartRequest {
  final String token;

  const DeviceVerificationStartRequest({required this.token});

  Map<String, dynamic> toJson() => _$DeviceVerificationStartRequestToJson(this);
}

@JsonSerializable(createToJson: false)
class DeviceVerificationStartResponse {
  final int sessionId;
  // raw RFC 6238 secret in base64, not the base32 used by authenticator apps
  final String secret;
  final String algorithm;
  final int digits;
  final int period;
  // unix seconds
  final int expiresAt;

  const DeviceVerificationStartResponse({
    required this.sessionId,
    required this.secret,
    required this.algorithm,
    required this.digits,
    required this.period,
    required this.expiresAt,
  });

  factory DeviceVerificationStartResponse.fromJson(Map<String, dynamic> json) =>
      _$DeviceVerificationStartResponseFromJson(json);
}

@JsonSerializable(createFactory: false)
class DeviceVerificationStatusRequest {
  final String token;
  final int sessionId;

  const DeviceVerificationStatusRequest({
    required this.token,
    required this.sessionId,
  });

  Map<String, dynamic> toJson() =>
      _$DeviceVerificationStatusRequestToJson(this);
}

@JsonEnum()
enum VerificationOutcome {
  pending,
  verified,
  blocked,
  cancelled,
  expired,
  // sent by a newer core, waited on like pending
  unknown;

  bool get isFinal => this != pending && this != unknown;
}

@JsonSerializable(createToJson: false)
class DeviceVerificationStatus {
  final int sessionId;
  @JsonKey(unknownEnumValue: VerificationOutcome.unknown)
  final VerificationOutcome outcome;
  // unix seconds
  final int expiresAt;
  // unix seconds, set only for an administrator decision
  final int? resolvedAt;

  const DeviceVerificationStatus({
    required this.sessionId,
    required this.outcome,
    required this.expiresAt,
    this.resolvedAt,
  });

  factory DeviceVerificationStatus.fromJson(Map<String, dynamic> json) =>
      _$DeviceVerificationStatusFromJson(json);
}

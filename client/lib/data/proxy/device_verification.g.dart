// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_verification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

const _$DeviceVerificationStartRequestFieldMap = <String, String>{
  'token': 'token',
};

Map<String, dynamic> _$DeviceVerificationStartRequestToJson(
  DeviceVerificationStartRequest instance,
) => <String, dynamic>{'token': instance.token};

DeviceVerificationStartResponse _$DeviceVerificationStartResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DeviceVerificationStartResponse', json, ($checkedConvert) {
  final val = DeviceVerificationStartResponse(
    sessionId: $checkedConvert('session_id', (v) => (v as num).toInt()),
    secret: $checkedConvert('secret', (v) => v as String),
    algorithm: $checkedConvert('algorithm', (v) => v as String),
    digits: $checkedConvert('digits', (v) => (v as num).toInt()),
    period: $checkedConvert('period', (v) => (v as num).toInt()),
    expiresAt: $checkedConvert('expires_at', (v) => (v as num).toInt()),
  );
  return val;
}, fieldKeyMap: const {'sessionId': 'session_id', 'expiresAt': 'expires_at'});

const _$DeviceVerificationStartResponseFieldMap = <String, String>{
  'sessionId': 'session_id',
  'secret': 'secret',
  'algorithm': 'algorithm',
  'digits': 'digits',
  'period': 'period',
  'expiresAt': 'expires_at',
};

const _$DeviceVerificationStatusRequestFieldMap = <String, String>{
  'token': 'token',
  'sessionId': 'session_id',
};

Map<String, dynamic> _$DeviceVerificationStatusRequestToJson(
  DeviceVerificationStatusRequest instance,
) => <String, dynamic>{
  'token': instance.token,
  'session_id': instance.sessionId,
};

DeviceVerificationStatus _$DeviceVerificationStatusFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'DeviceVerificationStatus',
  json,
  ($checkedConvert) {
    final val = DeviceVerificationStatus(
      sessionId: $checkedConvert('session_id', (v) => (v as num).toInt()),
      outcome: $checkedConvert(
        'outcome',
        (v) => $enumDecode(
          _$VerificationOutcomeEnumMap,
          v,
          unknownValue: VerificationOutcome.unknown,
        ),
      ),
      expiresAt: $checkedConvert('expires_at', (v) => (v as num).toInt()),
      resolvedAt: $checkedConvert('resolved_at', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'sessionId': 'session_id',
    'expiresAt': 'expires_at',
    'resolvedAt': 'resolved_at',
  },
);

const _$DeviceVerificationStatusFieldMap = <String, String>{
  'sessionId': 'session_id',
  'outcome': 'outcome',
  'expiresAt': 'expires_at',
  'resolvedAt': 'resolved_at',
};

const _$VerificationOutcomeEnumMap = {
  VerificationOutcome.pending: 'pending',
  VerificationOutcome.verified: 'verified',
  VerificationOutcome.blocked: 'blocked',
  VerificationOutcome.cancelled: 'cancelled',
  VerificationOutcome.expired: 'expired',
  VerificationOutcome.unknown: 'unknown',
};

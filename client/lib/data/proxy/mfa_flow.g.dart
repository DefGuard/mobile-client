// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mfa_flow.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

const _$MfaFlowStartRequestFieldMap = <String, String>{
  'locationId': 'location_id',
  'pubkey': 'pubkey',
  'postureData': 'posture_data',
  'selectedMethods': 'selected_methods',
  'possessionChallengeSolution': 'possession_challenge_solution',
};

Map<String, dynamic> _$MfaFlowStartRequestToJson(
  MfaFlowStartRequest instance,
) => <String, dynamic>{
  'location_id': instance.locationId,
  'pubkey': instance.pubkey,
  'posture_data': instance.postureData?.toJson(),
  'selected_methods': instance.selectedMethods
      .map((e) => _$MfaMethodEnumMap[e]!)
      .toList(),
  'possession_challenge_solution': ?instance.possessionChallengeSolution
      ?.toJson(),
};

const _$MfaMethodEnumMap = {
  MfaMethod.totp: 0,
  MfaMethod.email: 1,
  MfaMethod.openid: 2,
  MfaMethod.biometric: 3,
  MfaMethod.fido2: 5,
};

const _$MfaFlowStepStartRequestFieldMap = <String, String>{
  'token': 'token',
  'method': 'method',
};

Map<String, dynamic> _$MfaFlowStepStartRequestToJson(
  MfaFlowStepStartRequest instance,
) => <String, dynamic>{
  'token': instance.token,
  'method': _$MfaMethodEnumMap[instance.method]!,
};

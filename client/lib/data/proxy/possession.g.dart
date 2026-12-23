// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'possession.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PossessionProof _$PossessionProofFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PossessionProof',
      json,
      ($checkedConvert) {
        final val = PossessionProof(
          identityId: $checkedConvert('identity_id', (v) => v as String),
          challengeId: $checkedConvert('challenge_id', (v) => v as String),
          result: $checkedConvert('result', (v) => v as Map<String, dynamic>),
        );
        return val;
      },
      fieldKeyMap: const {
        'identityId': 'identity_id',
        'challengeId': 'challenge_id',
      },
    );

const _$PossessionProofFieldMap = <String, String>{
  'identityId': 'identity_id',
  'challengeId': 'challenge_id',
  'result': 'result',
};

Map<String, dynamic> _$PossessionProofToJson(PossessionProof instance) =>
    <String, dynamic>{
      'identity_id': instance.identityId,
      'challenge_id': instance.challengeId,
      'result': instance.result,
    };

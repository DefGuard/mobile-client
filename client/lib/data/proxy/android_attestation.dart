import 'dart:typed_data';

Map<String, dynamic> androidAttestationStartBody(int deviceId) => {
  'device_id': deviceId,
  'attestation_identity': {
    'backend': {'AndroidKeystore': null},
  },
};

class AndroidAttestationChallenge {
  final String sessionId;
  final Uint8List data;

  const AndroidAttestationChallenge._(this.sessionId, this.data);

  factory AndroidAttestationChallenge.fromResponse(Object? response) {
    if (response
        case {
          'challenge': {
            'session_id': final String sessionId,
            'data': final List<dynamic> data,
            'challenge': {'AndroidKeystore': null},
          },
        }
        when sessionId.isNotEmpty &&
            data.isNotEmpty &&
            data.every((byte) => byte is int && byte >= 0 && byte <= 255)) {
      return AndroidAttestationChallenge._(
        sessionId,
        Uint8List.fromList(data.cast<int>()),
      );
    }
    throw const FormatException('Invalid Android attestation challenge');
  }

  Map<String, dynamic> finishBody(int deviceId, List<Uint8List> chain) => {
    'device_id': deviceId,
    'solution': {
      'session_id': sessionId,
      'result': {
        'AndroidKeystore': {'certificate_chain_der': chain},
      },
    },
  };
}

String? verifiedAndroidIdentityId(Object? response) {
  const attested = 2;
  if (response case {
    'identity_state': {
      'attestation_status': attested,
      'identity_id': final String id,
    },
  } when id.isNotEmpty) {
    return id;
  }
  return null;
}

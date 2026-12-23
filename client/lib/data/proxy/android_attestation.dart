import 'dart:typed_data';

// Edge encodes the empty AndroidKeystore variant as a named key with a null value.
Map<String, dynamic> androidAttestationStartBody(int deviceId) => {
  'device_id': deviceId,
  'attestation_identity': {
    'backend': {'AndroidKeystore': null},
  },
};

class AndroidAttestationChallenge {
  /// Finish echoes this challenge ID. The cookie identifies the enrollment session.
  final String sessionId;

  /// The Android plugin hashes these original CBOR bytes once for Keystore.
  final Uint8List data;

  const AndroidAttestationChallenge._(this.sessionId, this.data);

  factory AndroidAttestationChallenge.fromResponse(Object? response) {
    // Check the byte range before Uint8List truncates out-of-range values.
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

  /// Pass the chain in Keystore order. Core treats the first certificate as the leaf.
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

/// Returns null unless Finish confirms both Attested status and a usable ID.
String? verifiedAndroidIdentityId(Object? response) {
  // The wire value comes from ATTESTATION_STATUS_ATTESTED in device_identity.proto.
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

import 'dart:typed_data';

import 'package:json_annotation/json_annotation.dart';

part 'possession.g.dart';

class PossessionChallenge {
  final String id;

  /// Sign these bytes unchanged. Core binds them to the device, location,
  /// posture snapshot and, for MFA, the ordered methods.
  final Uint8List data;

  const PossessionChallenge._(this.id, this.data);

  factory PossessionChallenge.fromJson(Object? json) {
    // Core enforces expiry and single use against the stored challenge.
    // A positive timestamp here only checks the response format.
    if (json
        case {
          'challenge_id': final String id,
          'data': final List<dynamic> data,
          'expires_at': final int expiresAt,
        }
        when id.isNotEmpty &&
            expiresAt > 0 &&
            data.isNotEmpty &&
            data.every((byte) => byte is int && byte >= 0 && byte <= 255)) {
      return PossessionChallenge._(id, Uint8List.fromList(data.cast<int>()));
    }
    throw const FormatException('Invalid device possession challenge');
  }
}

@JsonSerializable()
class PossessionProof {
  final String identityId;
  final String challengeId;
  final Map<String, dynamic> result;

  const PossessionProof({
    required this.identityId,
    required this.challengeId,
    required this.result,
  });

  factory PossessionProof.ecdsa({
    required String identityId,
    required String challengeId,
    required Uint8List signature,
  }) => PossessionProof(
    identityId: identityId,
    challengeId: challengeId,
    result: {
      // Algorithm 2 is SIGNATURE_ALGORITHM_ECDSA_SHA256 in device_identity.proto.
      'Signature': {'algorithm': 2, 'signature': signature},
    },
  );

  factory PossessionProof.fromJson(Map<String, dynamic> json) =>
      _$PossessionProofFromJson(json);
  Map<String, dynamic> toJson() => _$PossessionProofToJson(this);
}

typedef PossessionSigner =
    Future<PossessionProof> Function(PossessionChallenge challenge);

class PossessionProofException implements Exception {
  final String message;

  const PossessionProofException(this.message);

  @override
  String toString() => message;
}

/// The second request may authorize a tunnel or start an MFA factor. Do not
/// automatically start another attempt if that response is lost.
Future<T> requestWithPossessionProof<T>({
  required Future<T> Function(PossessionProof?) send,
  required PossessionChallenge? Function(T) readChallenge,
  required PossessionSigner? sign,
}) async {
  // Only Core knows whether this attempt needs proof. Without a challenge,
  // the caller still has to interpret the response as approval or denial.
  final first = await send(null);
  final challenge = readChallenge(first);
  if (challenge == null) return first;
  if (sign == null) {
    throw const PossessionProofException(
      'This device cannot prove its identity.',
    );
  }
  final proof = await sign(challenge);
  final response = await send(proof);
  // Each attempt allows one proof. A second challenge cannot authorize
  // the tunnel or open the first MFA step.
  if (readChallenge(response) != null) {
    throw const PossessionProofException(
      'The server requested a second device identity proof. Please try again.',
    );
  }
  return response;
}

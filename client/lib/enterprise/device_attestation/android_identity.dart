import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:drift/drift.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/proxy/possession.dart';
import 'package:mobile/logging.dart';

class AndroidIdentityStore {
  final AppDatabase db;

  const AndroidIdentityStore(this.db);

  // Device IDs are local to a Core instance. Include its UUID so two
  // instances can enroll the same device number on this phone.
  String aliasFor(DefguardInstance instance) =>
      'defguard-attestation-${instance.uuid}-${instance.deviceId}';

  Future<DefguardInstance> load(DefguardInstance instance) => (db.select(
    db.defguardInstances,
  )..where((row) => row.id.equals(instance.id))).getSingle();

  Future<void> deleteKeyForInstance(
    DefguardInstance instance, {
    DeviceIdentityPlugin keystore = const DeviceIdentityPlugin(),
  }) async {
    // A pending key belongs to the instance even without a confirmed identity ID.
    final current = await load(instance);
    final alias = current.androidIdentityAlias;
    if (alias == null) return;
    // A mismatched alias could delete another instance's key.
    if (alias != aliasFor(current)) {
      throw StateError('Android identity alias does not match the instance');
    }
    await keystore.deleteIdentity(alias);
  }

  Future<void> save(
    DefguardInstance instance,
    String alias, {
    String? identityId,
  }) async {
    final updated =
        await (db.update(
          db.defguardInstances,
        )..where((row) => row.id.equals(instance.id))).write(
          DefguardInstancesCompanion(
            androidIdentityAlias: Value(alias),
            androidIdentityId: Value(identityId),
          ),
        );
    // If the instance disappeared, enrollment must not proceed to Finish
    // with a key the client can no longer look up.
    if (updated != 1) {
      throw StateError('The Android identity instance no longer exists');
    }
  }
}

class AndroidPossessionSigner {
  final AndroidIdentityStore identities;
  final DefguardInstance instance;
  final DeviceIdentityPlugin keystore;

  const AndroidPossessionSigner(
    this.identities,
    this.instance, {
    this.keystore = const DeviceIdentityPlugin(),
  });

  Future<PossessionProof> sign(PossessionChallenge challenge) async {
    talker.debug(
      'Preparing Android device possession proof for instance ${instance.id}',
    );
    try {
      final identity = await identities.load(instance);
      final alias = identity.androidIdentityAlias;
      final identityId = identity.androidIdentityId;
      // Only a confirmed enrollment links this local key to an ID known to Core.
      if (alias == null ||
          alias.isEmpty ||
          identityId == null ||
          identityId.isEmpty) {
        throw const PossessionProofException(
          'Android device attestation is not confirmed for this instance.',
        );
      }
      // AndroidKeyStore's SHA256withECDSA hashes the issued bytes internally.
      final signature = await keystore.signPossession(alias, challenge.data);
      if (signature.isEmpty) {
        throw const PossessionProofException(
          'Android returned an empty device signature.',
        );
      }
      talker.info(
        'Prepared Android device possession proof for instance ${instance.id}',
      );
      return PossessionProof.ecdsa(
        identityId: identityId,
        challengeId: challenge.id,
        signature: signature,
      );
    } on PossessionProofException {
      talker.warning(
        'Android device possession proof unavailable for instance ${instance.id}',
      );
      rethrow;
    } on DeviceIdentityException catch (error) {
      talker.warning(
        'Android device possession proof failed for instance ${instance.id} (${error.code.name})',
      );
      if (error.code == IdentityErrorCode.identityLost) {
        throw const PossessionProofException(
          'The Android device key is missing. Contact your administrator.',
        );
      }
      throw const PossessionProofException(
        'Android could not sign the device identity challenge.',
      );
    } catch (_) {
      talker.error(
        'Could not prepare Android device possession proof for instance ${instance.id}',
      );
      throw const PossessionProofException(
        'Could not prepare Android device identity proof.',
      );
    }
  }
}

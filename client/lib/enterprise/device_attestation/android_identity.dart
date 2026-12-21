import 'dart:convert';

import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:drift/drift.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/proxy/possession.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/utils/keychain.dart';

class AndroidIdentityStore {
  final AppDatabase db;
  final FlutterSecureStorage legacyStorage;

  const AndroidIdentityStore(this.db, {this.legacyStorage = secureStorage});

  String aliasFor(DefguardInstance instance) =>
      'defguard-attestation-${instance.uuid}-${instance.deviceId}';

  Future<DefguardInstance> load(DefguardInstance instance) async {
    final current = await _row(instance).getSingle();
    if (current.androidIdentityAlias != null) return current;

    // Development builds stored these two fields in secure storage. Import both
    // states, including an alias that has no confirmed Finish response yet.
    final alias = aliasFor(current);
    final legacy = await legacyStorage.read(key: alias);
    if (legacy == null) return current;
    final Object? metadata;
    try {
      metadata = jsonDecode(legacy);
    } on FormatException {
      throw const PossessionProofException(
        'The stored Android identity is invalid.',
      );
    }
    if (metadata is! Map<String, dynamic> || metadata['alias'] != alias) {
      throw const PossessionProofException(
        'The stored Android identity is invalid.',
      );
    }
    final identityId = metadata['identity_id'];
    if (identityId != null && (identityId is! String || identityId.isEmpty)) {
      throw const PossessionProofException(
        'The stored Android identity is invalid.',
      );
    }
    await (db.update(db.defguardInstances)..where(
          (row) =>
              row.id.equals(current.id) & row.androidIdentityAlias.isNull(),
        ))
        .write(
          DefguardInstancesCompanion(
            androidIdentityAlias: Value(alias),
            androidIdentityId: Value(identityId as String?),
          ),
        );
    final imported = await _row(instance).getSingle();
    try {
      await legacyStorage.delete(key: alias);
    } catch (_) {
      talker.warning('Could not remove legacy Android identity metadata');
    }
    return imported;
  }

  SimpleSelectStatement<$DefguardInstancesTable, DefguardInstance> _row(
    DefguardInstance instance,
  ) =>
      db.select(db.defguardInstances)
        ..where((row) => row.id.equals(instance.id));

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

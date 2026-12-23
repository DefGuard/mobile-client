import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:drift/drift.dart';
import 'package:mobile/data/db/database.dart';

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

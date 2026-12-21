import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:dio/dio.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/open/api.dart';

import 'android_identity.dart';

class AndroidEnrollmentAttestation {
  final ProxyApi api;
  final DeviceIdentityPlugin keystore;
  final AndroidIdentityStore identities;

  const AndroidEnrollmentAttestation({
    required this.api,
    this.keystore = const DeviceIdentityPlugin(),
    required this.identities,
  });

  /// Attempts attestation using the still-active enrollment session. A failure
  /// leaves the already saved VPN configuration usable.
  Future<void> run(Uri url, {required DefguardInstance instance}) async {
    final alias = identities.aliasFor(instance);
    var stage = 'read local state';
    talker.debug(
      'Starting Android enrollment attestation for instance ${instance.id}',
    );
    try {
      // An earlier Finish may have reached Core without an acknowledgement.
      if ((await identities.load(instance)).androidIdentityAlias != null) {
        return;
      }

      stage = 'start';
      final challenge = await api.startAndroidAttestation(
        url,
        instance.deviceId,
      );
      stage = 'generate identity';
      final chain = await keystore.generateAttestedIdentity(
        alias,
        challenge.data,
      );
      stage = 'save pending identity';
      try {
        // Save before Finish so an ambiguous response cannot orphan a registered key.
        await identities.save(instance, alias);
      } catch (_) {
        await keystore.deleteIdentity(alias);
        rethrow;
      }

      stage = 'finish';
      final identityId = await api.finishAndroidAttestation(
        url,
        instance.deviceId,
        challenge,
        chain,
      );
      if (identityId == null) {
        talker.warning('Core did not confirm Android enrollment attestation');
        return;
      }
      stage = 'save verified identity';
      await identities.save(instance, alias, identityId: identityId);
      talker.info(
        'Saved Android enrollment identity for instance ${instance.id}',
      );
    } on DioException catch (error) {
      talker.warning(
        'Android enrollment attestation failed at $stage (HTTP ${error.response?.statusCode ?? 'unavailable'})',
      );
    } catch (_) {
      // Do not log exceptions that might contain the challenge or evidence.
      talker.warning('Android enrollment attestation failed at $stage');
    }
  }
}

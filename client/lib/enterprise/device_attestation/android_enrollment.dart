import 'dart:convert';

import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/open/api.dart';
import 'package:mobile/utils/keychain.dart';

class AndroidEnrollmentAttestation {
  final ProxyApi api;
  final DeviceIdentityPlugin keystore;
  final FlutterSecureStorage storage;

  const AndroidEnrollmentAttestation({
    required this.api,
    this.keystore = const DeviceIdentityPlugin(),
    this.storage = secureStorage,
  });

  /// Attempts attestation using the still-active enrollment session. A failure
  /// leaves the already saved VPN configuration usable.
  Future<void> run(
    Uri url, {
    required String instanceUuid,
    required int deviceId,
  }) async {
    final alias = 'defguard-attestation-$instanceUuid-$deviceId';
    var stage = 'read local state';
    try {
      // An earlier finish may have reached Core without an acknowledgement.
      if (await storage.read(key: alias) != null) return;

      stage = 'start';
      final challenge = await api.startAndroidAttestation(url, deviceId);
      stage = 'generate identity';
      final chain = await keystore.generateAttestedIdentity(
        alias,
        challenge.data,
      );
      stage = 'save pending identity';
      try {
        // Save before Finish so an ambiguous response cannot orphan a registered key.
        await storage.write(key: alias, value: jsonEncode({'alias': alias}));
      } catch (_) {
        await keystore.deleteIdentity(alias);
        rethrow;
      }

      stage = 'finish';
      final identityId = await api.finishAndroidAttestation(
        url,
        deviceId,
        challenge,
        chain,
      );
      if (identityId == null) {
        talker.warning('Core did not confirm Android enrollment attestation');
        return;
      }
      stage = 'save verified identity';
      await storage.write(
        key: alias,
        value: jsonEncode({'alias': alias, 'identity_id': identityId}),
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

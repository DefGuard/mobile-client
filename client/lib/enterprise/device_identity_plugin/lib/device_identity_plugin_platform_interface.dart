import 'dart:typed_data';

import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'device_identity_plugin_method_channel.dart';
import 'device_identity_types.dart';

abstract class DeviceIdentityPluginPlatform extends PlatformInterface {
  DeviceIdentityPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static DeviceIdentityPluginPlatform _instance =
      MethodChannelDeviceIdentityPlugin();

  static DeviceIdentityPluginPlatform get instance => _instance;

  static set instance(DeviceIdentityPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<List<Uint8List>> generateAttestedIdentity(
    String alias,
    Uint8List challengeData,
  );

  /// iOS only. The returned key ID is the alias in every later call.
  Future<String> createAppAttestKey();

  /// iOS only. After [IdentityErrorCode.temporarilyUnavailable], retry with the same
  /// key and data. After any other error, discard the key.
  ///
  /// Never call this for a key that is already attested. Apple reports that as
  /// [IdentityErrorCode.identityLost] too, which would discard a valid key.
  Future<Uint8List> attestAppAttestKey(String keyId, Uint8List challengeData);

  /// Returns a signature on Android and an App Attest assertion object on iOS.
  Future<Uint8List> signPossession(String alias, Uint8List data);

  Future<bool> hasIdentity(String alias);

  Future<void> deleteIdentity(String alias);
}

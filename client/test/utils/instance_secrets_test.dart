import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/utils/instance_secrets.dart';
import 'package:mobile/utils/keychain.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Map<String, String> secretsOf(String uuid, int deviceId) => {
    wireguardKeyStorageKey(uuid, deviceId): 'wireguard-key',
    tokenStorageKey(uuid, deviceId): 'token',
    mfaStorageKey(uuid, deviceId): 'mfa',
    appAttestKeyStorageKey(uuid, deviceId): 'app-attest-key-id',
    identityIdStorageKey(uuid, deviceId): 'identity-id',
  };

  test(
    'removing an instance deletes all of its secrets and no others',
    () async {
      final otherInstance = secretsOf('other', 7);
      final otherDevice = secretsOf('instance', 8);
      FlutterSecureStorage.setMockInitialValues({
        ...secretsOf('instance', 7),
        ...otherInstance,
        ...otherDevice,
      });
      expect(await secureStorage.readAll(), hasLength(15));

      await removeInstanceSecrets(uuid: 'instance', deviceId: 7);

      expect(await secureStorage.readAll(), {...otherInstance, ...otherDevice});
    },
  );
}

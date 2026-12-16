import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'method_channel_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => answer(null));

  final bytes = Uint8List.fromList([0, 128, 255]);
  final calls = <String, Future<Object?> Function()>{
    'createAppAttestKey': platform.createAppAttestKey,
    'attestAppAttestKey': () => platform.attestAppAttestKey('key-id', bytes),
    'signPossession': () => platform.signPossession('key-id', bytes),
  };

  test('key creation sends no arguments and returns the key ID', () async {
    answer((call) async {
      expect(call.method, 'createAppAttestKey');
      expect(call.arguments, isNull);
      return 'key-id';
    });

    expect(await platform.createAppAttestKey(), 'key-id');
  });

  test(
    'attestation forwards the key ID and the exact challenge bytes',
    () async {
      final attestation = Uint8List.fromList([4, 0, 5]);
      answer((call) async {
        expect(call.method, 'attestAppAttestKey');
        final arguments = call.arguments as Map<Object?, Object?>;
        expect(arguments['alias'], 'key-id');
        expect(arguments['challengeData'], orderedEquals(bytes));
        return attestation;
      });

      expect(
        await platform.attestAppAttestKey('key-id', bytes),
        orderedEquals(attestation),
      );
    },
  );

  for (final MapEntry(key: method, value: invoke) in calls.entries) {
    const nativeCodes = {
      'UNSUPPORTED': IdentityErrorCode.unsupported,
      'IDENTITY_LOST': IdentityErrorCode.identityLost,
      'TEMPORARILY_UNAVAILABLE': IdentityErrorCode.temporarilyUnavailable,
      'INVALID_CHALLENGE': IdentityErrorCode.invalidChallenge,
      'BACKEND_FAILURE': IdentityErrorCode.backendFailure,
    };
    for (final MapEntry(key: native, value: code) in nativeCodes.entries) {
      test('$method maps $native to ${code.name}', () async {
        answer((_) async => throw PlatformException(code: native));

        await expectLater(invoke(), throwsCode(code));
      });
    }

    test('$method without a result is a backend failure', () async {
      answer((_) async => null);

      await expectLater(invoke(), throwsCode(IdentityErrorCode.backendFailure));
    });

    test('$method is unsupported where the platform lacks it', () async {
      await expectLater(invoke(), throwsCode(IdentityErrorCode.unsupported));
    });
  }
}

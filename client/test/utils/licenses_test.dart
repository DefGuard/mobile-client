import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/utils/licenses.dart';

Future<bool> _hasCronetLicense(WidgetTester tester) async {
  final found = await tester.runAsync(
    () => LicenseRegistry.licenses.any(
      (entry) =>
          entry.packages.contains(cronetLicensePackage) &&
          entry.paragraphs.isNotEmpty,
    ),
  );
  return found ?? false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(LicenseRegistry.reset);

  testWidgets(
    'Cronet license is registered on Android',
    (tester) async {
      registerBundledLicenses();
      expect(await _hasCronetLicense(tester), isTrue);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );

  testWidgets(
    'Cronet license is not registered on iOS',
    (tester) async {
      registerBundledLicenses();
      expect(await _hasCronetLicense(tester), isFalse);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );
}

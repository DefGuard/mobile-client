import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/utils/licenses.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Cronet license is available in the license registry', (
    tester,
  ) async {
    registerBundledLicenses();

    await tester.runAsync(() async {
      final cronet = await LicenseRegistry.licenses.firstWhere(
        (entry) => entry.packages.contains('cronet'),
      );
      expect(cronet.paragraphs, isNotEmpty);
    });
  });
}

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const cronetLicensePackage = 'cronet';

void registerBundledLicenses() {
  final licenses = {
    // Cronet is bundled only in the Android build.
    if (defaultTargetPlatform == TargetPlatform.android)
      cronetLicensePackage: 'assets/licenses/cronet-LICENSE',
  };

  for (final entry in licenses.entries) {
    LicenseRegistry.addLicense(() async* {
      final text = await rootBundle.loadString(entry.value);
      yield LicenseEntryWithLineBreaks([entry.key], text);
    });
  }
}

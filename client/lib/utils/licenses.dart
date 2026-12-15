import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

void registerBundledLicenses() {
  const licenses = {'cronet': 'assets/licenses/cronet-LICENSE'};

  for (final entry in licenses.entries) {
    LicenseRegistry.addLicense(() async* {
      final text = await rootBundle.loadString(entry.value);
      yield LicenseEntryWithLineBreaks([entry.key], text);
    });
  }
}

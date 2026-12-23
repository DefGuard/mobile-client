import 'package:flutter/foundation.dart';
import 'package:mobile/logging.dart';
import 'package:pub_semver/pub_semver.dart';

const coreVersionHeader = 'defguard-core-version';

// lowest 2.3.0 pre-release, so alpha and beta cores qualify too
final minDeviceVerificationCoreVersion = Version(2, 3, 0).firstPreRelease;

bool supportsDeviceVerification(Version? coreVersion) =>
    coreVersion != null && coreVersion >= minDeviceVerificationCoreVersion;

/// Last core version reported by each proxy, kept in memory only.
class CoreVersions extends ValueNotifier<Map<String, Version>> {
  CoreVersions() : super(const {});

  Version? forProxy(String proxyUrl) => value[Uri.parse(proxyUrl).authority];

  void record(Uri uri, String rawVersion) {
    final Version version;
    try {
      version = Version.parse(rawVersion);
    } on FormatException catch (e) {
      talker.error('Invalid core version header from ${uri.authority}', e);
      return;
    }
    if (value[uri.authority] == version) return;
    value = {...value, uri.authority: version};
  }
}

final coreVersions = CoreVersions();

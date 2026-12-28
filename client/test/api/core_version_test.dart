import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/data/core_versions.dart';
import 'package:mobile/open/core_version_interceptor.dart';
import 'package:pub_semver/pub_semver.dart';

class _HeaderAdapter implements HttpClientAdapter {
  _HeaderAdapter({required this.status, this.version});

  final int status;
  final String? version;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '',
    status,
    headers: {
      coreVersionHeader: [?version],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  const proxyUrl = 'https://proxy.example/';
  final endpoint = Uri.parse('https://proxy.example/api/v1/poll');

  late CoreVersions versions;
  setUp(() => versions = CoreVersions());

  Dio dio({int status = 200, String? version}) => Dio()
    ..httpClientAdapter = _HeaderAdapter(status: status, version: version)
    ..interceptors.add(CoreVersionInterceptor(versions));

  test('2.3 and newer cores support device verification', () {
    for (final (version, supported) in [
      ('2.2.9', false),
      ('2.3.0-alpha1', true),
      ('2.3.0', true),
      ('2.3.0+3302ad4', true),
      ('2.10.0', true),
      ('3.0.0', true),
    ]) {
      expect(
        supportsDeviceVerification(Version.parse(version)),
        supported,
        reason: version,
      );
    }
    expect(supportsDeviceVerification(null), isFalse);
  });

  test('records the version per proxy and notifies on change only', () async {
    var notifications = 0;
    versions.addListener(() => notifications++);

    await dio(version: '2.3.0').postUri(endpoint);
    await dio(version: '2.3.0').postUri(endpoint);

    expect(versions.forProxy(proxyUrl), Version(2, 3, 0));
    expect(versions.forProxy('https://other.example'), isNull);
    expect(notifications, 1);
  });

  test('records the version from an error response', () async {
    await expectLater(
      dio(status: 500, version: '2.3.1').postUri(endpoint),
      throwsA(isA<DioException>()),
    );
    expect(versions.forProxy(proxyUrl), Version(2, 3, 1));
  });

  test('a missing or invalid header keeps the last known version', () async {
    await dio(version: '2.3.0').postUri(endpoint);
    await dio().postUri(endpoint);
    await dio(version: 'garbage').postUri(endpoint);

    expect(versions.forProxy(proxyUrl), Version(2, 3, 0));
  });
}

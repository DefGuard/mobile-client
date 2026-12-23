import 'package:dio/dio.dart';
import 'package:mobile/data/core_versions.dart';

class CoreVersionInterceptor extends Interceptor {
  CoreVersionInterceptor(this._versions);

  final CoreVersions _versions;

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _record(response);
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response case final response?) _record(response);
    handler.next(err);
  }

  void _record(Response response) {
    final version = response.headers[coreVersionHeader]?.firstOrNull;
    if (version == null) return;
    _versions.record(response.requestOptions.uri, version);
  }
}

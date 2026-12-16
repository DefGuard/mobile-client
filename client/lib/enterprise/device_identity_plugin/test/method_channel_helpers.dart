import 'package:device_identity_plugin/device_identity_plugin.dart';
import 'package:device_identity_plugin/device_identity_plugin_method_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

final platform = MethodChannelDeviceIdentityPlugin();

void answer(Future<Object?> Function(MethodCall call)? handler) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(platform.methodChannel, handler);

Matcher throwsCode(IdentityErrorCode code) => throwsA(
  isA<DeviceIdentityException>().having((error) => error.code, 'code', code),
);

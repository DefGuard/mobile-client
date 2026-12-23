// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_verification_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Verifies this device for one instance. Disposing it only stops the wait, the
/// session lives on in core and starting again joins it.

@ProviderFor(DeviceVerification)
final deviceVerificationProvider = DeviceVerificationFamily._();

/// Verifies this device for one instance. Disposing it only stops the wait, the
/// session lives on in core and starting again joins it.
final class DeviceVerificationProvider
    extends $NotifierProvider<DeviceVerification, DeviceVerificationState> {
  /// Verifies this device for one instance. Disposing it only stops the wait, the
  /// session lives on in core and starting again joins it.
  DeviceVerificationProvider._({
    required DeviceVerificationFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'deviceVerificationProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$deviceVerificationHash();

  @override
  String toString() {
    return r'deviceVerificationProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DeviceVerification create() => DeviceVerification();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceVerificationState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceVerificationState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is DeviceVerificationProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$deviceVerificationHash() =>
    r'a10f16dd1d3b468b1207fbd39f745c381fb3cfe2';

/// Verifies this device for one instance. Disposing it only stops the wait, the
/// session lives on in core and starting again joins it.

final class DeviceVerificationFamily extends $Family
    with
        $ClassFamilyOverride<
          DeviceVerification,
          DeviceVerificationState,
          DeviceVerificationState,
          DeviceVerificationState,
          int
        > {
  DeviceVerificationFamily._()
    : super(
        retry: null,
        name: r'deviceVerificationProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Verifies this device for one instance. Disposing it only stops the wait, the
  /// session lives on in core and starting again joins it.

  DeviceVerificationProvider call(int instanceId) =>
      DeviceVerificationProvider._(argument: instanceId, from: this);

  @override
  String toString() => r'deviceVerificationProvider';
}

/// Verifies this device for one instance. Disposing it only stops the wait, the
/// session lives on in core and starting again joins it.

abstract class _$DeviceVerification extends $Notifier<DeviceVerificationState> {
  late final _$args = ref.$arg as int;
  int get instanceId => _$args;

  DeviceVerificationState build(int instanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<DeviceVerificationState, DeviceVerificationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeviceVerificationState, DeviceVerificationState>,
              DeviceVerificationState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

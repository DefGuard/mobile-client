// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_status.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(blockedInstanceIds)
final blockedInstanceIdsProvider = BlockedInstanceIdsProvider._();

final class BlockedInstanceIdsProvider
    extends
        $FunctionalProvider<AsyncValue<Set<int>>, Set<int>, Stream<Set<int>>>
    with $FutureModifier<Set<int>>, $StreamProvider<Set<int>> {
  BlockedInstanceIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blockedInstanceIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blockedInstanceIdsHash();

  @$internal
  @override
  $StreamProviderElement<Set<int>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Set<int>> create(Ref ref) {
    return blockedInstanceIds(ref);
  }
}

String _$blockedInstanceIdsHash() =>
    r'8c1545ed3556535ba6bf88a5f278be4bcc42dff6';

/// Closes the active tunnel once its instance blocks this device.

@ProviderFor(blockedTunnelGuard)
final blockedTunnelGuardProvider = BlockedTunnelGuardProvider._();

/// Closes the active tunnel once its instance blocks this device.

final class BlockedTunnelGuardProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Closes the active tunnel once its instance blocks this device.
  BlockedTunnelGuardProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blockedTunnelGuardProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blockedTunnelGuardHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return blockedTunnelGuard(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$blockedTunnelGuardHash() =>
    r'6c34cb807e4922c6a4a53e179316833b00fc6634';

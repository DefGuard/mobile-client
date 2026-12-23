// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blocked_device_notice.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Tells the user once that an instance started blocking this device. Blocks
/// known at startup are left to the instance screen.

@ProviderFor(blockedDeviceNotice)
final blockedDeviceNoticeProvider = BlockedDeviceNoticeProvider._();

/// Tells the user once that an instance started blocking this device. Blocks
/// known at startup are left to the instance screen.

final class BlockedDeviceNoticeProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Tells the user once that an instance started blocking this device. Blocks
  /// known at startup are left to the instance screen.
  BlockedDeviceNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'blockedDeviceNoticeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$blockedDeviceNoticeHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return blockedDeviceNotice(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$blockedDeviceNoticeHash() =>
    r'56a3a24211dff065241b06056d6fbe876e6b01ba';

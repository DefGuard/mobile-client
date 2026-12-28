import 'dart:async';

import 'package:drift/drift.dart' show BooleanExpressionOperators, Value;
import 'package:flutter/foundation.dart';
import 'package:mobile/data/db/database.dart';
import 'package:mobile/data/db/enums.dart';
import 'package:mobile/logging.dart';
import 'package:mobile/open/riverpod/plugin/plugin.dart';
import 'package:mobile/plugin.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_status.g.dart';

Future<void> setDeviceStatus(
  AppDatabase db,
  int instanceId,
  DeviceStatus status,
) async {
  await (db.update(
    db.defguardInstances,
  )..where((row) => row.id.equals(instanceId))).write(
    DefguardInstancesCompanion(deviceStatus: Value(status)),
  );
  talker.info("Device status of instance $instanceId is now ${status.name}");
}

/// Core starts sessions only for enabled devices, so an earlier block was
/// lifted. A verified device stays verified until core reports otherwise.
Future<void> liftDeviceBlock(AppDatabase db, int instanceId) =>
    (db.update(db.defguardInstances)..where(
          (row) =>
              row.id.equals(instanceId) &
              row.deviceStatus.equalsValue(DeviceStatus.blocked),
        ))
        .write(
          const DefguardInstancesCompanion(
            deviceStatus: Value(DeviceStatus.unverified),
          ),
        );

@Riverpod(keepAlive: true)
Stream<Set<int>> blockedInstanceIds(Ref ref) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.defguardInstances)
    ..where((row) => row.deviceStatus.equalsValue(DeviceStatus.blocked));
  return query
      .watch()
      .map((instances) => {for (final instance in instances) instance.id})
      .distinct(setEquals);
}

/// Closes the active tunnel once its instance blocks this device.
@Riverpod(keepAlive: true)
void blockedTunnelGuard(Ref ref) {
  final tunnel = ref.watch(pluginActiveTunnelStateProvider);
  final blocked = ref.watch(blockedInstanceIdsProvider).value;
  if (tunnel == null || blocked == null) return;
  if (!blocked.contains(tunnel.instanceId)) return;

  final plugin = ref.read(wireguardPluginProvider);
  unawaited(
    Future(() async {
      talker.warning(
        "Device blocked by instance ${tunnel.instanceId}, closing its tunnel",
      );
      try {
        await plugin.closeTunnel();
      } catch (e, st) {
        talker.error("Failed to close the tunnel of a blocked device", e, st);
      }
    }),
  );
}

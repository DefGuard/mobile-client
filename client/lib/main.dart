// Dependencies like talker_flutter still use the framework widgets, which need the framework's localizations.
// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart' as flutter_cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter_material;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/data/client_identity.dart';
import 'package:mobile/enterprise/config_update.dart';
import 'package:mobile/open/riverpod/biometrics_state.dart';
import 'package:mobile/open/riverpod/router/router.dart';
import 'package:mobile/open/widgets/toaster/toaster_provider.dart';
import 'package:mobile/plugin.dart';
import 'package:mobile/theme.dart';
import 'package:mobile/utils/keychain.dart';
import 'package:mobile/utils/licenses.dart';
import 'package:mobile/utils/notifications.dart';
import 'package:rive/rive.dart' as rive;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerBundledLicenses();
  await initSecureStorage();
  await initNotifications();
  await clientIdentity.warmUp();
  await rive.RiveNative.init();
  runApp(
    ProviderScope(
      child: ConfigurationUpdater(child: BiometricsController(child: _App())),
    ),
  );
}

class _App extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(pluginEventRouterProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      routerConfig: router,
      theme: defguardThemeData,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        flutter_material.DefaultMaterialLocalizations.delegate,
        flutter_cupertino.DefaultCupertinoLocalizations.delegate,
        flutter_material.DefaultWidgetsLocalizations.delegate,
      ],
      builder: (context, child) => ToasterProvider(child: child),
    );
  }
}

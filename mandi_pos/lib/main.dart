import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/database/app_database.dart';
import 'core/database/database_providers.dart';
import 'features/master_data/presentation/master_data_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final (:powerSyncDb, appDb: _) = await AppDatabase.openWithPowerSync();

  runApp(
    ProviderScope(
      overrides: [
        powerSyncDatabaseProvider.overrideWithValue(powerSyncDb),
      ],
      child: const MandiPosApp(),
    ),
  );
}

class MandiPosApp extends StatelessWidget {
  const MandiPosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mandi POS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)),
        useMaterial3: true,
      ),
      home: const MasterDataShell(),
    );
  }
}

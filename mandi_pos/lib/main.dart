import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/database/app_database.dart';
import 'core/database/database_providers.dart';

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
      home: const _BootstrapPlaceholderScreen(),
    );
  }
}

class _BootstrapPlaceholderScreen extends ConsumerWidget {
  const _BootstrapPlaceholderScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balancesAsync = ref.watch(
      partyBalancesProvider((partyType: null, activeOnly: true, searchQuery: null)),
    );
    final stockAsync = ref.watch(
      godownStockProvider((godownId: null, commodityId: null, includeZeroStock: false)),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Mandi POS')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Parties loaded: ${balancesAsync.valueOrNull?.length ?? 0}'),
            const SizedBox(height: 8),
            Text('Godown stock lines: ${stockAsync.valueOrNull?.length ?? 0}'),
          ],
        ),
      ),
    );
  }
}

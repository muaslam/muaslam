import 'package:material_ui/material_ui.dart';

import 'godowns_screen.dart';
import 'parties_screen.dart';
import 'products_screen.dart';

/// Responsive shell hosting the three Stage 2 Master Data modules:
/// Godowns, Products, and Parties.
class MasterDataShell extends StatefulWidget {
  const MasterDataShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MasterDataShell> createState() => _MasterDataShellState();
}

class _MasterDataShellState extends State<MasterDataShell> {
  late int _selectedIndex;

  static const _titles = [
    'Godowns (گودام)',
    'Products & Packings (اجناس)',
    'Parties & Khata (پارٹیز)',
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 720;

    final body = IndexedStack(
      index: _selectedIndex,
      children: const [
        GodownsScreen(),
        ProductsScreen(),
        PartiesScreen(),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (i) =>
                      setState(() => _selectedIndex = i),
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.warehouse_outlined),
                      selectedIcon: Icon(Icons.warehouse),
                      label: Text('Godowns'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.grain_outlined),
                      selectedIcon: Icon(Icons.grain),
                      label: Text('Products'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.people_outline),
                      selectedIcon: Icon(Icons.people),
                      label: Text('Parties'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (i) =>
                  setState(() => _selectedIndex = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.warehouse_outlined),
                  selectedIcon: Icon(Icons.warehouse),
                  label: 'Godowns',
                ),
                NavigationDestination(
                  icon: Icon(Icons.grain_outlined),
                  selectedIcon: Icon(Icons.grain),
                  label: 'Products',
                ),
                NavigationDestination(
                  icon: Icon(Icons.people_outline),
                  selectedIcon: Icon(Icons.people),
                  label: 'Parties',
                ),
              ],
            ),
    );
  }
}

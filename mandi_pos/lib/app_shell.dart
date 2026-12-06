import 'package:material_ui/material_ui.dart';

import 'features/master_data/presentation/godowns_screen.dart';
import 'features/master_data/presentation/parties_screen.dart';
import 'features/master_data/presentation/products_screen.dart';
import 'features/pos_billing/presentation/pos_billing_screen.dart';

/// Top-level responsive application shell combining POS Billing and
/// Master Data modules (Godowns, Products, Parties).
class MandiHomeShell extends StatefulWidget {
  const MandiHomeShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MandiHomeShell> createState() => _MandiHomeShellState();
}

class _MandiHomeShellState extends State<MandiHomeShell> {
  late int _selectedIndex;

  static const _titles = [
    'Mandi POS Billing (بلنگ)',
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
        PosBillingScreen(),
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
                      icon: Icon(Icons.point_of_sale_outlined),
                      selectedIcon: Icon(Icons.point_of_sale),
                      label: Text('POS Bill'),
                    ),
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
                  icon: Icon(Icons.point_of_sale_outlined),
                  selectedIcon: Icon(Icons.point_of_sale),
                  label: 'POS Bill',
                ),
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

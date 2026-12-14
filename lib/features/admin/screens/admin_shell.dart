import 'package:material_ui/material_ui.dart';

import '../theme/admin_colors.dart';
import 'admin_dashboard_screen.dart';
import 'admin_login_screen.dart';
import 'admin_settings_screen.dart';
import 'category_management_screen.dart';
import 'coupon_management_screen.dart';
import 'customer_management_screen.dart';
import 'order_management_screen.dart';
import 'payment_management_screen.dart';
import 'product_management_screen.dart';
import 'reports_screen.dart';
import 'stock_management_screen.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;

  static const _items = <(IconData, String, Widget)>[
    (Icons.dashboard_outlined, 'Dashboard', AdminDashboardScreen()),
    (Icons.inventory_2_outlined, 'Products', ProductManagementScreen()),
    (Icons.category_outlined, 'Categories', CategoryManagementScreen()),
    (Icons.warehouse_outlined, 'Stock', StockManagementScreen()),
    (Icons.receipt_long_outlined, 'Orders', OrderManagementScreen()),
    (Icons.people_outline, 'Customers', CustomerManagementScreen()),
    (Icons.payments_outlined, 'Payments', PaymentManagementScreen()),
    (Icons.discount_outlined, 'Coupons', CouponManagementScreen()),
    (Icons.bar_chart_outlined, 'Reports', ReportsScreen()),
    (Icons.settings_outlined, 'Settings', AdminSettingsScreen()),
  ];

  void _logout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AdminLoginScreen()),
    );
  }

  Widget _sidebar({required bool inDrawer}) {
    // Material, not Container: ListTile paints its selected and hover colors on it.
    return Material(
      color: AdminColors.sidebar,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Poshak',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AdminColors.brown,
                    ),
                  ),
                  Text(
                    'ADMIN PANEL',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: _items.length,
                itemBuilder: (context, i) {
                  final selected = i == _index;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: ListTile(
                      selected: selected,
                      selectedTileColor: AdminColors.brown,
                      selectedColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      leading: Icon(_items[i].$1),
                      title: Text(_items[i].$2),
                      onTap: () {
                        setState(() => _index = i);
                        if (inDrawer) Navigator.of(context).pop();
                      },
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: _logout,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        // Back returns to the dashboard first instead of leaving the panel.
        return PopScope(
          canPop: _index == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) setState(() => _index = 0);
          },
          child: Scaffold(
            backgroundColor: AdminColors.beige,
            appBar: wide
                ? null
                : AppBar(
                    backgroundColor: AdminColors.beige,
                    foregroundColor: AdminColors.text,
                    title: Text(_items[_index].$2),
                  ),
            drawer: wide ? null : Drawer(child: _sidebar(inDrawer: true)),
            body: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(width: 240, child: _sidebar(inDrawer: false)),
                      Expanded(child: _items[_index].$3),
                    ],
                  )
                : _items[_index].$3,
          ),
        );
      },
    );
  }
}


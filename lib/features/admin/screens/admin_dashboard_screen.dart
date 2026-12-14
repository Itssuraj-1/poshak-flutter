import 'package:material_ui/material_ui.dart';
import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../theme/admin_colors.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/order_tile.dart';
import '../widgets/stat_card.dart';
import '../widgets/status_chip.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AdminStore.instance;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final lowStock = store.lowStockProducts;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Admin Dashboard',
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AdminColors.text)),
              const SizedBox(height: 4),
              const Text('Overview of your store performance.',
                  style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 24),
              StatGrid(
                cards: [
                  StatCard(
                      icon: Icons.shopping_bag_outlined,
                      label: 'Total Orders',
                      value: '${store.totalOrders}'),
                  StatCard(
                      icon: Icons.account_balance_wallet_outlined,
                      label: 'Total Revenue',
                      value: formatNpr(store.totalRevenue)),
                  StatCard(
                      icon: Icons.people_outline,
                      label: 'Total Customers',
                      value: '${store.totalCustomers}'),
                  StatCard(
                      icon: Icons.warning_amber_rounded,
                      label: 'Low Stock Items',
                      value: '${lowStock.length}',
                      accent: lowStock.isEmpty ? null : Colors.red),
                ],
              ),
              const SizedBox(height: 24),
              AdminSection(
                title: 'Recent Orders',
                child: Column(
                  children: [
                    for (final o in store.recentOrders)
                      OrderTile(order: o),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AdminSection(
                title: 'Low Stock Alerts',
                child: lowStock.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('All products are well stocked.'),
                      )
                    : Column(
                        children: [
                          for (final p in lowStock)
                            ListTile(
                              title: Text(p.name),
                              subtitle: Text('SKU: ${p.sku}'),
                              trailing: StatusChip(
                                  text: '${p.stock} left', color: Colors.red),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}


import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/stat_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Reports & Sales',
    subtitle:
        'Cancelled and refunded orders are left out. '
        'Revenue includes shipping.',
    builder: (store) {
      final saleCount = store.sales.length;
      final byCategory = store.salesByCategory;
      final itemSales = byCategory.fold(0, (sum, e) => sum + e.value);
      return [
        StatGrid(
          cards: [
            StatCard(
              icon: Icons.account_balance_wallet_outlined,
              label: 'Revenue',
              value: formatNpr(store.totalRevenue),
            ),
            StatCard(
              icon: Icons.shopping_bag_outlined,
              label: 'Sales',
              value: '$saleCount',
            ),
            StatCard(
              icon: Icons.trending_up,
              label: 'Average order value',
              value: formatNpr(
                saleCount == 0 ? 0 : (store.totalRevenue / saleCount).round(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        AdminSection(
          title: 'Orders by Status',
          child: Column(
            children: [
              for (final s in OrderStatus.values)
                ListTile(
                  title: Text(s.label),
                  trailing: Text(
                    '${store.orders.where((o) => o.status == s).length}',
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AdminSection.list(
          title: 'Sales by Category (excl. shipping)',
          empty: 'No sales yet.',
          rows: [
            for (final MapEntry(:key, :value) in byCategory)
              ListTile(
                title: Text(store.categoryName(key)),
                subtitle: Text(
                  '${(value * 100 / itemSales).round()}% of sales',
                ),
                trailing: Text(formatNpr(value)),
              ),
          ],
        ),
        const SizedBox(height: 16),
        AdminSection.list(
          title: 'Top Products',
          empty: 'No sales yet.',
          rows: [
            for (final p in store.topProducts)
              ListTile(
                title: Text(p.name),
                subtitle: Text('${p.units} sold'),
                trailing: Text(formatNpr(p.revenue)),
              ),
          ],
        ),
      ];
    },
  );
}

import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/order_tile.dart';
import '../widgets/status_chip.dart';

class CustomerManagementScreen extends StatefulWidget {
  const CustomerManagementScreen({super.key});

  @override
  State<CustomerManagementScreen> createState() =>
      _CustomerManagementScreenState();
}

class _CustomerManagementScreenState extends State<CustomerManagementScreen> {
  String _query = '';

  void _showOrders(AdminStore store, AdminCustomer c) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Orders by ${c.name}'),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            // Rebuilds when a status changes on the order opened from here.
            child: ListenableBuilder(
              listenable: store,
              builder: (context, _) {
                final orders = store.ordersOf(c.id);
                return orders.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No orders yet.'),
                      )
                    : Column(
                        children: [for (final o in orders) OrderTile(order: o)],
                      );
              },
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _row(AdminStore store, AdminCustomer c) => ListTile(
    title: Text(c.name),
    subtitle: Text('${c.email}\n${c.phone}\nJoined ${formatDate(c.joinedAt)}'),
    isThreeLine: true,
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusChip.active(c.isActive, inactive: 'Blocked'),
        RowMenu(
          actions: {
            'View orders': () => _showOrders(store, c),
            c.isActive ? 'Block' : 'Unblock': () =>
                store.setCustomerActive(c.id, !c.isActive),
          },
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Customer Management',
    subtitle: 'View customers and control their access.',
    builder: (store) => [
      AdminSearchField(
        hint: 'Search by name, email or phone',
        onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
      ),
      AdminSection.list(
        empty: 'No customers found.',
        rows: [
          for (final c in store.customers)
            if (c.name.toLowerCase().contains(_query) ||
                c.email.toLowerCase().contains(_query) ||
                c.phone.contains(_query))
              _row(store, c),
        ],
      ),
    ],
  );
}

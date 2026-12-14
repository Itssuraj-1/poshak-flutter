import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/order_tile.dart';

class OrderManagementScreen extends StatefulWidget {
  const OrderManagementScreen({super.key});

  @override
  State<OrderManagementScreen> createState() => _OrderManagementScreenState();
}

class _OrderManagementScreenState extends State<OrderManagementScreen> {
  OrderStatus? _status;

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Order Management',
    subtitle: 'Tap an order to see its details or change its status.',
    builder: (store) => [
      FilterBar<OrderStatus?>(
        options: {null: 'All', for (final s in OrderStatus.values) s: s.label},
        selected: _status,
        onSelected: (s) => setState(() => _status = s),
      ),
      AdminSection.list(
        empty: 'No orders found.',
        rows: [
          for (final o in store.orders)
            if (_status == null || o.status == _status) OrderTile(order: o),
        ],
      ),
    ],
  );
}

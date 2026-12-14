import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import '../screens/admin_order_detail_screen.dart';
import 'status_chip.dart';

/// Order row that opens the order's details.
class OrderTile extends StatelessWidget {
  final AdminOrder order;
  const OrderTile({super.key, required this.order});

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(order.id, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(
      '${order.customerName} • ${order.itemCount} item(s)\n'
      '${formatDate(order.date)}',
    ),
    trailing: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(formatNpr(order.total)),
        const SizedBox(height: 4),
        StatusChip.order(order.status),
      ],
    ),
    onTap: () => Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AdminOrderDetailScreen(orderId: order.id),
      ),
    ),
  );
}

import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/features/notification/controller/notification_controller.dart';
import 'package:poshak_flutter/features/notification/model/notification_model.dart';

import '../models/admin_models.dart';
import '../theme/admin_colors.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/payment_action.dart';
import '../widgets/status_chip.dart';

class AdminOrderDetailScreen extends StatelessWidget {
  final String orderId;
  const AdminOrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AdminColors.beige,
    appBar: AppBar(
      backgroundColor: AdminColors.beige,
      foregroundColor: AdminColors.text,
      title: const Text('Order Details'),
    ),
    body: AdminPage(
      title: orderId,
      subtitle: 'Items, payment and delivery status.',
      builder: (store) {
        final order = store.orders.firstWhere((o) => o.id == orderId);
        final customer = store.customers
            .where((c) => c.id == order.customerId)
            .firstOrNull;
        return [
          AdminSection(
            title: 'Order',
            child: Column(
              children: [
                ListTile(
                  title: const Text('Placed on'),
                  trailing: Text(formatDate(order.date)),
                ),
                ListTile(
                  title: const Text('Status'),
                  trailing: DropdownButton<OrderStatus>(
                    value: order.status,
                    items: [
                      for (final s in OrderStatus.values)
                        DropdownMenuItem(value: s, child: Text(s.label)),
                    ],
                    onChanged: (s) {
                      if (s == null || s == order.status) return;

                      store.setOrderStatus(orderId, s);

                      // Tell the customer about the status change.
                      NotificationController.instance.addNotification(
                        type: NotificationType.status,
                        title: 'Order ${s.label}',
                        message: 'Your order $orderId is now ${s.label}.',
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AdminSection(
            title: 'Customer',
            child: ListTile(
              title: Text(order.customerName),
              subtitle: customer == null
                  ? null
                  : Text('${customer.email}\n${customer.phone}'),
            ),
          ),
          const SizedBox(height: 16),
          AdminSection(
            title: 'Items',
            child: Column(
              children: [
                for (final i in order.items)
                  ListTile(
                    title: Text(i.name),
                    subtitle: Text('${i.quantity} × ${formatNpr(i.unitPrice)}'),
                    trailing: Text(formatNpr(i.total)),
                  ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Subtotal'),
                  trailing: Text(formatNpr(order.subtotal)),
                ),
                ListTile(
                  title: const Text('Shipping'),
                  trailing: Text(formatNpr(order.shippingFee)),
                ),
                ListTile(
                  title: const Text(
                    'Total',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Text(
                    formatNpr(order.total),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AdminSection(
            title: 'Payment',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: Text(order.paymentMethod.label),
                  trailing: StatusChip.payment(order.paymentStatus),
                ),
                PaymentAction(order: order),
              ],
            ),
          ),
        ];
      },
    ),
  );
}
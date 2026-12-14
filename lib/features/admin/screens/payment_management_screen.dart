import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import '../widgets/admin_widgets.dart';
import '../widgets/payment_action.dart';
import '../widgets/stat_card.dart';
import '../widgets/status_chip.dart';

class PaymentManagementScreen extends StatefulWidget {
  const PaymentManagementScreen({super.key});

  @override
  State<PaymentManagementScreen> createState() =>
      _PaymentManagementScreenState();
}

class _PaymentManagementScreenState extends State<PaymentManagementScreen> {
  PaymentStatus? _status;

  Widget _row(AdminOrder o) => ListTile(
    title: Text(o.id, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${o.customerName} • ${o.paymentMethod.label}'),
        Text('Order ${o.status.label.toLowerCase()} • ${formatDate(o.date)}'),
        PaymentAction(order: o),
      ],
    ),
    trailing: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(formatNpr(o.total)),
        const SizedBox(height: 4),
        StatusChip.payment(o.paymentStatus),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => AdminPage(
    title: 'Payment Management',
    subtitle: 'Track payments and refunds for each order.',
    builder: (store) => [
      StatGrid(
        cards: [
          StatCard(
            icon: Icons.check_circle_outline,
            label: 'Collected',
            value: formatNpr(store.paymentTotal(PaymentStatus.paid)),
          ),
          StatCard(
            icon: Icons.schedule,
            label: 'Awaiting payment',
            value: formatNpr(store.paymentTotal(PaymentStatus.pending)),
          ),
          StatCard(
            icon: Icons.undo,
            label: 'Total refunded',
            value: formatNpr(store.paymentTotal(PaymentStatus.refunded)),
          ),
        ],
      ),
      const SizedBox(height: 24),
      FilterBar<PaymentStatus?>(
        options: {
          null: 'All',
          for (final s in PaymentStatus.values) s: s.label,
        },
        selected: _status,
        onSelected: (s) => setState(() => _status = s),
      ),
      AdminSection.list(
        empty: 'No payments found.',
        rows: [
          for (final o in store.orders)
            if (_status == null || o.paymentStatus == _status) _row(o),
        ],
      ),
    ],
  );
}

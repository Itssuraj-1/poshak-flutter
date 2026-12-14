import 'package:material_ui/material_ui.dart';

import '../data/admin_store.dart';
import '../models/admin_models.dart';
import 'admin_widgets.dart';

/// Button for the order's next payment step; empty when there is none.
class PaymentAction extends StatelessWidget {
  final AdminOrder order;
  const PaymentAction({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final next = order.nextPaymentStatus;
    if (next == null) return const SizedBox.shrink();
    final label = next == PaymentStatus.paid
        ? 'Mark as paid'
        : 'Mark as refunded';
    return TextButton(
      onPressed: () async {
        final ok = await confirm(
          context,
          title: '$label?',
          message:
              '${order.id}: ${formatNpr(order.total)} by '
              '${order.paymentMethod.label}. This only updates the record; '
              'no money is moved. It cannot be undone.',
          action: 'Confirm',
        );
        if (ok) AdminStore.instance.advancePayment(order.id);
      },
      child: Text(label),
    );
  }
}

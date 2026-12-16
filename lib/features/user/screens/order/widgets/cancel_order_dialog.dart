import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/features/notification/controller/notification_controller.dart';
import 'package:poshak_flutter/features/notification/model/notification_model.dart';

import 'order_widgets.dart';

Future<void> showCancelOrderDialog(
  BuildContext context, {
  required ValueChanged<String> onConfirm,
}) async {
  String selectedReason = 'Changed my mind';

  final reasons = [
    'Changed my mind',
    'Ordered by mistake',
    'Found a better price',
    'Delivery taking too long',
    'Other',
  ];

  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: orderCream,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            title: const Text(
              'Cancel Order?',
              style: TextStyle(color: orderDark, fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Please select a reason for cancelling your order.',
                  style: TextStyle(color: orderDark),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: selectedReason,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: 'Cancellation Reason',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  items: reasons.map((reason) {
                    return DropdownMenuItem<String>(
                      value: reason,
                      child: Text(reason),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedReason = value;
                      });
                    }
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text(
                  'Keep Order',
                  style: TextStyle(color: orderDark),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(dialogContext);

                  // Notify the customer that the order was cancelled.
                  NotificationController.instance.addNotification(
                    type: NotificationType.status,
                    title: 'Order Cancelled',
                    message:
                        'Your order has been cancelled. Reason: $selectedReason.',
                  );

                  onConfirm(selectedReason);
                },
                child: const Text('Cancel Order'),
              ),
            ],
          );
        },
      );
    },
  );
}
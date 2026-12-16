import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/features/notification/controller/notification_controller.dart';
import 'package:poshak_flutter/features/notification/model/notification_model.dart';

import 'widgets/order_widgets.dart';

class PaymentScreen extends StatefulWidget {
  final int totalAmount;
  const PaymentScreen({super.key, required this.totalAmount});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // SELECTED PAYMENT METHOD

  String selectedPayment = 'eSewa';

  // PAYMENT METHODS

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'name': 'eSewa',
      'icon': Icons.account_balance_wallet,
      'color': const Color(0xFF55A94F),
    },
    {
      'name': 'Khalti',
      'icon': Icons.account_balance_wallet,
      'color': const Color(0xFF6C3B8F),
    },
    {
      'name': 'Fonepay',
      'icon': Icons.payment,
      'color': const Color(0xFFCF3535),
    },
    {
      'name': 'Cash On Delivery',
      'icon': Icons.payments_outlined,
      'color': orderBrown,
    },
  ];

  // PAYMENT METHOD CARD

  Widget paymentMethodCard(Map<String, dynamic> method) {
    final bool isSelected = selectedPayment == method['name'];

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = method['name'];
        });
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 10),

        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),

        decoration: BoxDecoration(
          color: const Color(0xFFFAF8F3),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: isSelected ? orderBrown : orderBorder,
            width: isSelected ? 1.5 : 1,
          ),
        ),

        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? orderBrown : Colors.grey,
            ),

            const SizedBox(width: 15),

            Icon(method['icon'], color: method['color'], size: 27),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                method['name'],
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: orderDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CONFIRM PAYMENT

  void confirmPayment() {
    // Create notifications for the real events.
    final notifications = NotificationController.instance;

    if (selectedPayment != 'Cash On Delivery') {
      notifications.addNotification(
        type: NotificationType.payment,
        title: 'Payment Received',
        message:
            'We received your payment of Rs. ${widget.totalAmount} via $selectedPayment.',
      );
    }

    notifications.addNotification(
      type: NotificationType.order,
      title: 'Order Confirmed',
      message: selectedPayment == 'Cash On Delivery'
          ? 'Your order of Rs. ${widget.totalAmount} has been placed. Pay on delivery.'
          : 'Your order of Rs. ${widget.totalAmount} has been placed successfully.',
    );

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor: orderCream,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          title: const Text(
            'Payment Confirmed',
            style: TextStyle(color: orderDark, fontWeight: FontWeight.bold),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 55),

              const SizedBox(height: 15),

              const Text(
                'Your order has been placed successfully!',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              Text(
                'Payment Method: $selectedPayment',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),

              Text(
                'Amount: Rs.${widget.totalAmount}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: orderBrown,
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('OK', style: TextStyle(color: orderBrown)),
            ),
          ],
        );
      },
    );
  }

  // PAYMENT DETAILS SECTION

  Widget paymentDetailsSection() {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.account_balance_wallet_outlined, color: orderDark),

              SizedBox(width: 12),

              Text(
                'Payment Details',
                style: TextStyle(fontWeight: FontWeight.bold, color: orderDark),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Row(
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: orderDark,
                ),
              ),

              const Spacer(),

              Text(
                'Rs.${widget.totalAmount}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: orderDark,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          OrderButton(label: 'Confirm Payment', onPressed: confirmPayment),
        ],
      ),
    );
  }

  // MAIN BUILD

  @override
  Widget build(BuildContext context) {
    return OrderShell(
      title: 'Payment',

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            // PAYMENT METHODS

            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Row(
                    children: [
                      Icon(Icons.credit_card_outlined, color: orderDark),

                      SizedBox(width: 12),

                      Text(
                        'Select Payment Method',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: orderDark,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ...paymentMethods.map((method) => paymentMethodCard(method)),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // PAYMENT DETAILS
            paymentDetailsSection(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'order_widgets.dart';

class PaymentMethodCard extends StatelessWidget {
  final String selectedMethod;
  final ValueChanged<String> onChanged;

  const PaymentMethodCard({
    super.key,
    required this.selectedMethod,
    required this.onChanged,
  });

  final List<Map<String, dynamic>> paymentMethods = const [
    {
      'name': 'eSewa',
      'subtitle': 'Pay securely using eSewa',
      'icon': Icons.account_balance_wallet,
    },
    {
      'name': 'Khalti',
      'subtitle': 'Pay securely using Khalti',
      'icon': Icons.wallet,
    },
    {
      'name': 'Fonepay',
      'subtitle': 'Scan and pay using Fonepay',
      'icon': Icons.qr_code,
    },
    {
      'name': 'Cash on Delivery',
      'subtitle': 'Pay when your order arrives',
      'icon': Icons.money,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            number: 2,
            title: 'Payment Method',
          ),
          const SizedBox(height: 12),

          ...paymentMethods.map((method) {
            final name = method['name'] as String;
            final isSelected = selectedMethod == name;

            return GestureDetector(
              onTap: () => onChanged(name),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isSelected
                      ? orderSidebar
                      : Colors.white,
                  border: Border.all(
                    color: isSelected
                        ? orderBrown
                        : orderBorder,
                    width: isSelected ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      method['icon'] as IconData,
                      color: orderBrown,
                      size: 26,
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: orderDark,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            method['subtitle'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: isSelected
                          ? orderBrown
                          : Colors.grey,
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

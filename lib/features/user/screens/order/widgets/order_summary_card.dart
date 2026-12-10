
import 'package:flutter/material.dart';
import 'order_widgets.dart';

class OrderSummaryCard extends StatelessWidget {
  final double subtotal;
  final double shippingFee;
  final double discount;

  const OrderSummaryCard({
    super.key,
    required this.subtotal,
    this.shippingFee = 100,
    this.discount = 0,
  });

  double get total => subtotal + shippingFee - discount;

  String formatPrice(double price) {
    return 'Rs. ${price.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            number: 1,
            title: 'Order Summary',
          ),
          const SizedBox(height: 16),

          PriceLine(
            label: 'Subtotal',
            amount: formatPrice(subtotal),
          ),

          const SizedBox(height: 12),

          PriceLine(
            label: 'Shipping Fee',
            amount: formatPrice(shippingFee),
          ),

          const SizedBox(height: 12),

          PriceLine(
            label: 'Discount',
            amount: '- ${formatPrice(discount)}',
          ),

          const Divider(height: 28),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: orderDark,
                ),
              ),
              Text(
                formatPrice(total),
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: orderBrown,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

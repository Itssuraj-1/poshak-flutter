
import 'package:flutter/material.dart';

import 'order_widgets.dart';

class DeliveryAddressCard extends StatelessWidget {
  final String customerName;
  final String address;
  final String city;
  final String phone;

  const DeliveryAddressCard({
    super.key,
    this.customerName = 'Samrina',
    this.address = 'Ward 3, Lazimpat',
    this.city = 'Kathmandu, Nepal',
    this.phone = '9801234567',
  });

  @override
  Widget build(BuildContext context) {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: orderBrown,
                size: 22,
              ),
              SizedBox(width: 10),
              Text(
                'Delivery Address',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: orderDark,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            customerName,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: orderDark,
            ),
          ),

          const SizedBox(height: 8),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.home_outlined,
                color: orderBrown,
                size: 19,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  '$address\n$city',
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.6,
                    color: orderDark,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.phone_outlined,
                color: orderBrown,
                size: 19,
              ),

              const SizedBox(width: 10),

              Text(
                phone,
                style: const TextStyle(
                  fontSize: 12,
                  color: orderDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

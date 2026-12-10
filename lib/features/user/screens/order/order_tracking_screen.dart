
import 'package:flutter/material.dart';

import 'widgets/order_widgets.dart';
import 'widgets/order_status_timeline.dart';
import 'widgets/delivery_address_card.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  final String orderId = 'POS-2026-001';
  final String estimatedDelivery = '15 December 2026';
  final int currentStep = 2;

  @override
  Widget build(BuildContext context) {
    return OrderShell(
      title: 'Track Order',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order ID Card
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 1,
                    title: 'Track Your Order',
                  ),
                  const SizedBox(height: 18),

                  const Text(
                    'Order ID',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    orderId,
                    style: const TextStyle(
                      color: orderBrown,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Divider(height: 28),

                  Row(
                    children: [
                      const Icon(
                        Icons.local_shipping_outlined,
                        color: orderBrown,
                        size: 30,
                      ),
                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Estimated Delivery',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              estimatedDelivery,
                              style: const TextStyle(
                                color: orderDark,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Current Status
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 2,
                    title: 'Current Status',
                  ),
                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: orderSidebar,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          color: orderBrown,
                          size: 30,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shipped',
                                style: TextStyle(
                                  color: orderDark,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Your order is on its way.',
                                style: TextStyle(
                                  color: orderDark,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tracking Timeline
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 3,
                    title: 'Tracking History',
                  ),
                  const SizedBox(height: 20),

                  OrderStatusTimeline(
                    currentStep: currentStep,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Delivery Address
            const DeliveryAddressCard(),

            const SizedBox(height: 20),

            // Help Section
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 4,
                    title: 'Need Help?',
                  ),
                  const SizedBox(height: 10),

                  const Text(
                    'If you have any questions about your delivery, '
                    'please contact our customer support team.',
                    style: TextStyle(
                      color: orderDark,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 15),

                  OrderButton(
  label: 'Contact Support',
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Customer Support'),
          content: const Text(
            'For help with your order, please contact our support team.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  },
),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

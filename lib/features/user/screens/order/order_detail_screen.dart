import 'package:flutter/material.dart';
import 'widgets/order_widgets.dart';
import 'widgets/order_status_timeline.dart';
import 'widgets/delivery_address_card.dart';
import 'widgets/cancel_order_dialog.dart';
import 'order_tracking_screen.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  bool isCancelled = false;

  final String orderId = 'POS-2026-001';
  final String orderDate = '10 December 2026';

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Traditional Dress',
      'size': 'M',
      'quantity': 1,
      'price': 1500.0,
    },
    {
      'name': 'Casual Shirt',
      'size': 'L',
      'quantity': 2,
      'price': 1200.0,
    },
  ];

  double get subtotal {
    return products.fold<double>(
      0.0,
      (sum, product) {
        final price = (product['price'] as num).toDouble();
        final quantity = (product['quantity'] as num).toDouble();

        return sum + (price * quantity);
      },
    );
  }

  final double shippingFee = 100.0;

  @override
  Widget build(BuildContext context) {
    return OrderShell(
      title: 'Order Details',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Information
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 1,
                    title: 'Order Information',
                  ),
                  const SizedBox(height: 16),

                  PriceLine(
                    label: 'Order ID',
                    amount: orderId,
                  ),
                  const SizedBox(height: 10),

                  PriceLine(
                    label: 'Order Date',
                    amount: orderDate,
                  ),
                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Order Status',
                        style: TextStyle(color: orderDark),
                      ),
                      Text(
                        isCancelled ? 'Cancelled' : 'Shipped',
                        style: TextStyle(
                          color: isCancelled
                              ? Colors.red
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Order Products
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 2,
                    title: 'Ordered Products',
                  ),
                  const SizedBox(height: 16),

                  ...products.map((product) {
                    final price = product['price'] as num;
                    final quantity = product['quantity'] as num;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        children: [
                          Container(
                            height: 65,
                            width: 65,
                            decoration: BoxDecoration(
                              color: orderSidebar,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.shopping_bag_outlined,
                              color: orderBrown,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product['name'] as String,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: orderDark,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Size: ${product['size']} | Qty: $quantity',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Text(
                            'Rs. ${(price * quantity).toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: orderBrown,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Order Tracking
            if (!isCancelled)
              OrderPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeading(
                      number: 3,
                      title: 'Order Tracking',
                    ),
                    const SizedBox(height: 16),
                    const OrderStatusTimeline(currentStep: 2),

const SizedBox(height: 15),

SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: orderBrown,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const OrderTrackingScreen(),
        ),
      );
    },
    child: const Text('Track My Order'),
  ),
),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // Delivery Address
            const DeliveryAddressCard(),

            const SizedBox(height: 20),

            // Payment Summary
            OrderPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeading(
                    number: 4,
                    title: 'Payment Summary',
                  ),
                  const SizedBox(height: 16),

                  PriceLine(
                    label: 'Subtotal',
                    amount: 'Rs. ${subtotal.toStringAsFixed(0)}',
                  ),
                  const SizedBox(height: 10),

                  PriceLine(
                    label: 'Shipping Fee',
                    amount: 'Rs. ${shippingFee.toStringAsFixed(0)}',
                  ),

                  const Divider(height: 25),

                  PriceLine(
                    label: 'Total Amount',
                    amount:
                        'Rs. ${(subtotal + shippingFee).toStringAsFixed(0)}',
                  ),

                  const SizedBox(height: 10),

                  const PriceLine(
                    label: 'Payment Method',
                    amount: 'Cash on Delivery',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Cancel Order Button
            if (!isCancelled)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    showCancelOrderDialog(
                      context,
                      onConfirm: (reason) {
                        setState(() {
                          isCancelled = true;
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: const Duration(seconds: 3),
                            content: Text(
                              'Order cancelled. Reason: $reason',
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: const Text(
                    'Cancel Order',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            if (isCancelled)
              const Center(
                child: Text(
                  'This order has been cancelled.',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

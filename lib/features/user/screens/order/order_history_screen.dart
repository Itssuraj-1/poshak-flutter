
import 'package:flutter/material.dart';

import 'widgets/order_widgets.dart';
import 'order_detail_screen.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() =>
      _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  String selectedFilter = 'All';

  final List<Map<String, dynamic>> orders = [
    {
      'id': 'POS-2026-001',
      'date': '10 Dec 2026',
      'items': 'Traditional Dress, Casual Shirt',
      'total': 4000.0,
      'status': 'Shipped',
    },
    {
      'id': 'POS-2026-002',
      'date': '05 Dec 2026',
      'items': 'Kurti',
      'total': 1800.0,
      'status': 'Delivered',
    },
    {
      'id': 'POS-2026-003',
      'date': '02 Dec 2026',
      'items': 'Cotton Shirt',
      'total': 1200.0,
      'status': 'Processing',
    },
    {
      'id': 'POS-2026-004',
      'date': '28 Nov 2026',
      'items': 'Summer Dress',
      'total': 2500.0,
      'status': 'Cancelled',
    },
  ];

  final List<String> filters = [
    'All',
    'Processing',
    'Shipped',
    'Delivered',
    'Cancelled',
  ];

  List<Map<String, dynamic>> get filteredOrders {
    if (selectedFilter == 'All') {
      return orders;
    }

    return orders
        .where((order) => order['status'] == selectedFilter)
        .toList();
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'Delivered':
        return Colors.green;
      case 'Shipped':
        return Colors.blue;
      case 'Processing':
        return Colors.orange;
      case 'Cancelled':
        return Colors.red;
      default:
        return orderBrown;
    }
  }

  @override
  Widget build(BuildContext context) {
    return OrderShell(
      title: 'Order History',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              number: 1,
              title: 'My Orders',
            ),
            const SizedBox(height: 18),

            // Filter Buttons
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: filters.map((filter) {
                  final isSelected = selectedFilter == filter;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      selectedColor: orderBrown,
                      backgroundColor: orderSidebar,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : orderDark,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Order List
            if (filteredOrders.isEmpty)
              const OrderPanel(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text(
                      'No orders found.',
                      style: TextStyle(
                        color: orderDark,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              )
            else
              ...filteredOrders.map((order) {
                final status = order['status'] as String;
                final total = order['total'] as num;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: OrderPanel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                order['id'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: orderDark,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: getStatusColor(status)
                                    .withOpacity(0.12),
                                borderRadius:
                                    BorderRadius.circular(20),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                  color: getStatusColor(status),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 25),

                        PriceLine(
                          label: 'Order Date',
                          amount: order['date'] as String,
                        ),

                        const SizedBox(height: 10),

                        PriceLine(
                          label: 'Products',
                          amount: order['items'] as String,
                        ),

                        const SizedBox(height: 10),

                        PriceLine(
                          label: 'Total Amount',
                          amount:
                              'Rs. ${total.toStringAsFixed(0)}',
                        ),

                        const SizedBox(height: 18),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: orderBrown,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                vertical: 13,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const OrderDetailScreen(),
                                ),
                              );
                            },
                            child: const Text('View Details'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

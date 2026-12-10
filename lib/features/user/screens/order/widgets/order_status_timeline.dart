
import 'package:flutter/material.dart';

import 'order_widgets.dart';

class OrderStatusTimeline extends StatelessWidget {
  final int currentStep;

  const OrderStatusTimeline({
    super.key,
    this.currentStep = 2,
  });

  final List<Map<String, dynamic>> steps = const [
    {
      'title': 'Order Placed',
      'date': '12 Sept 2026',
    },
    {
      'title': 'Packed',
      'date': '13 Sept 2026',
    },
    {
      'title': 'Shipped',
      'date': '14 Sept 2026',
    },
    {
      'title': 'Delivered',
      'date': '15 Sept 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Progress',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: orderDark,
            ),
          ),

          const SizedBox(height: 25),

          Row(
            children: List.generate(steps.length, (index) {
              final completed = index <= currentStep;

              return Expanded(
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 9,
                      backgroundColor: completed
                          ? orderBrown
                          : Colors.transparent,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: orderBrown,
                            width: completed ? 0 : 1.5,
                          ),
                        ),
                        child: completed
                            ? const SizedBox.expand(
                                child: Icon(
                                  Icons.check,
                                  size: 12,
                                  color: Colors.white,
                                ),
                              )
                            : null,
                      ),
                    ),

                    if (index != steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          color: index < currentStep
                              ? orderBrown
                              : orderBorder,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),

          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(steps.length, (index) {
              final step = steps[index];
              final completed = index <= currentStep;

              return Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      step['title'],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: completed
                            ? orderDark
                            : Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      step['date'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

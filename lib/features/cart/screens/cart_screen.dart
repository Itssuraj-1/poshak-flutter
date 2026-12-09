import 'package:flutter/material.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _couponController = TextEditingController();
  double _discount = 0;
  static const double _shippingFee = 100;

  final List<CartItem> _cartItems = [
    CartItem(
      id: '1',
      name: "Women's Summer Sleeveless Dress",
      imageUrl: 'https://via.placeholder.com/150',
      color: 'White',
      size: 'M',
      price: 1500,
      quantity: 1,
    ),
    CartItem(
      id: '2',
      name: 'Casual Shirt',
      imageUrl: 'https://via.placeholder.com/150',
      color: 'Black',
      size: 'L',
      price: 1200,
      quantity: 2,
    ),
  ];

  double get _subtotal => _cartItems
      .where((item) => item.isSelected)
      .fold(0, (sum, item) => sum + item.totalPrice);

  double get _total {
    if (_subtotal == 0) return 0;
    final total = _subtotal + _shippingFee - _discount;
    return total < 0 ? 0 : total;
  }

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    if (code == 'POSHAK10') {
      setState(() => _discount = _subtotal * 0.10);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Coupon POSHAK10 applied (10% off)!')),
      );
    } else {
      setState(() => _discount = 0);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid coupon code')),
      );
    }
  }

  void _removeItem(int index) {
    final removed = _cartItems[index];
    setState(() => _cartItems.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removed.name} removed from cart'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => setState(() => _cartItems.insert(index, removed)),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        centerTitle: true,
      ),
      body: _cartItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 72,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text('Your cart is empty', style: TextStyle(fontSize: 18)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return CartItemTile(
                        item: item,
                        onSelectedChanged: (val) {
                          setState(() => item.isSelected = val ?? false);
                        },
                        onIncrement: () {
                          setState(() => item.quantity++);
                        },
                        onDecrement: () {
                          if (item.quantity > 1) {
                            setState(() => item.quantity--);
                          } else {
                            _removeItem(index);
                          }
                        },
                        onRemove: () => _removeItem(index),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 10,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _couponController,
                                decoration: InputDecoration(
                                  hintText: 'Apply Coupon Code (e.g. POSHAK10)',
                                  isDense: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: _applyCoupon,
                              child: const Text('Apply'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _summaryRow(
                          'Subtotal',
                          'Rs. ${_subtotal.toStringAsFixed(0)}',
                        ),
                        const SizedBox(height: 6),
                        _summaryRow(
                          'Shipping',
                          _subtotal > 0
                              ? 'Rs. ${_shippingFee.toStringAsFixed(0)}'
                              : 'Rs. 0',
                        ),
                        if (_discount > 0) ...[
                          const SizedBox(height: 6),
                          _summaryRow(
                            'Discount',
                            '- Rs. ${_discount.toStringAsFixed(0)}',
                            valueColor: Colors.green,
                          ),
                        ],
                        const Divider(height: 20),
                        _summaryRow(
                          'Total',
                          'Rs. ${_total.toStringAsFixed(0)}',
                          isBold: true,
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _subtotal == 0
                                ? null
                                : () {
                                    final selectedItems = _cartItems
                                        .where((i) => i.isSelected)
                                        .toList();
                                    // TODO: Navigate to 5.5 CheckoutScreen with selectedItems & _total
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Proceeding to checkout (${selectedItems.length} items)',
                                        ),
                                      ),
                                    );
                                  },
                            child: const Text('Proceed to Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    final style = TextStyle(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style.copyWith(color: valueColor)),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/user/screens/order/checkout_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../controller/cart_controller.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _couponController = TextEditingController();
  bool _couponApplied = false;
  static const double _shippingFee = 100;

  final CartController _cart = Get.find<CartController>();

  List<CartItem> get _cartItems => _cart.cartItems;

  // Out-of-stock items can't be bought, so they never count toward totals.
  List<CartItem> get _selectedItems =>
      _cartItems.where((item) => item.isSelected && item.inStock).toList();

  double get _subtotal =>
      _selectedItems.fold(0, (sum, item) => sum + item.totalPrice);

  // Recomputed live so the discount follows quantity/selection changes.
  double get _discount => _couponApplied ? _subtotal * 0.10 : 0;

  double get _total {
    if (_subtotal == 0) return 0;
    final total = _subtotal + _shippingFee - _discount;
    return total < 0 ? 0 : total;
  }

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    if (code == 'POSHAK10') {
      setState(() => _couponApplied = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 3),
          backgroundColor: AppColors.primaryDark,
          content: Text('Coupon POSHAK10 applied (10% off)!'),
        ),
      );
    } else {
      setState(() => _couponApplied = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 3),
          backgroundColor: AppColors.primaryDark,
          content: Text('Invalid coupon code'),
        ),
      );
    }
  }

  void _removeItem(int index) {
    final removed = _cartItems[index];
    _cart.removeAt(index);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        backgroundColor: AppColors.primaryDark,
        content: Text('${removed.name} removed from cart'),
        persist: false,
        action: SnackBarAction(
          label: 'Undo',
          textColor: AppColors.background,
          onPressed: () {
            _cart.insertAt(index, removed);
          },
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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Cart',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.border),
        ),
      ),
      body: Obx(
        () => _cartItems.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 72,
                      color: AppColors.textGrey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Your cart is empty',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Add clothes to see them here',
                      style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: _cartItems.length,
                      itemBuilder: (context, index) {
                        final item = _cartItems[index];
                        return CartItemTile(
                          item: item,
                          onSelectedChanged: (val) =>
                              _cart.setSelected(item, val ?? false),
                          onIncrement: () => _cart.increment(item),
                          onDecrement: () {
                            if (item.quantity > 1) {
                              _cart.decrement(item);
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
                      color: AppColors.card,
                      border: const Border(
                        top: BorderSide(color: AppColors.border),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.textDark.withValues(alpha: 0.06),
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
                                  style: const TextStyle(
                                    color: AppColors.textDark,
                                  ),
                                  decoration: InputDecoration(
                                    hintText:
                                        'Apply Coupon Code (e.g. POSHAK10)',
                                    hintStyle: const TextStyle(
                                      color: AppColors.textGrey,
                                      fontSize: 13,
                                    ),
                                    filled: true,
                                    fillColor: AppColors.field,
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: _applyCoupon,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryDark,
                                  foregroundColor: AppColors.card,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Apply'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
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
                              valueColor: Colors.green.shade700,
                            ),
                          ],
                          const Divider(height: 22, color: AppColors.border),
                          _summaryRow(
                            'Total',
                            'Rs. ${_total.toStringAsFixed(0)}',
                            isBold: true,
                            valueColor: AppColors.primaryDark,
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _subtotal == 0
                                  ? null
                                  : () {
                                      final selectedItems = _selectedItems;
                                      // TODO: Navigate to 5.5 CheckoutScreen with selectedItems & _total
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          backgroundColor:
                                              AppColors.primaryDark,
                                          content: Text(
                                            'Proceeding to checkout (${selectedItems.length} items)',
                                          ),
                                        ),
                                      );
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.card,
                                disabledBackgroundColor: AppColors.border,
                                disabledForegroundColor: AppColors.textGrey,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Proceed to Checkout',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _summaryRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold ? AppColors.textDark : AppColors.textGrey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: valueColor ?? AppColors.textDark,
          ),
        ),
      ],
    );
  }
}
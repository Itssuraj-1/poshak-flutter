import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/cart_item_tile.dart';

class CartController extends GetxController {
  final RxList<CartItem> cartItems = <CartItem>[].obs;

  static const String _cartKey = 'cart_items';

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_cartKey) ?? [];
    cartItems.assignAll(
      saved.map(
        (s) => CartItem.fromJson(jsonDecode(s) as Map<String, dynamic>),
      ),
    );
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _cartKey,
      cartItems.map((item) => jsonEncode(item.toJson())).toList(),
    );
  }

  /// Same product + size + color merges into one line instead of a duplicate.
  Future<void> addToCart(CartItem item) async {
    final existing = cartItems.firstWhereOrNull((i) => i.id == item.id);
    if (existing != null) {
      existing.quantity += item.quantity;
      cartItems.refresh();
    } else {
      cartItems.add(item);
    }
    await _save();
  }

  Future<void> removeAt(int index) async {
    cartItems.removeAt(index);
    await _save();
  }

  Future<void> insertAt(int index, CartItem item) async {
    // Other items may have been removed since, so clamp the index.
    cartItems.insert(index.clamp(0, cartItems.length), item);
    await _save();
  }

  Future<void> increment(CartItem item) async {
    item.quantity++;
    cartItems.refresh();
    await _save();
  }

  Future<void> decrement(CartItem item) async {
    if (item.quantity > 1) {
      item.quantity--;
      cartItems.refresh();
      await _save();
    }
  }

  Future<void> setSelected(CartItem item, bool selected) async {
    item.isSelected = selected;
    cartItems.refresh();
    await _save();
  }
}

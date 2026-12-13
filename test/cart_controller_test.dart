import 'package:flutter_test/flutter_test.dart';
import 'package:poshak_flutter/features/cart/controller/cart_controller.dart';
import 'package:poshak_flutter/features/cart/widgets/cart_item_tile.dart';
import 'package:shared_preferences/shared_preferences.dart';

CartItem _item(String size, {int qty = 1}) => CartItem(
  id: 'Dress|$size|Black',
  name: 'Dress',
  image: 'assets/dress.png',
  color: 'Black',
  size: size,
  price: 1500,
  quantity: qty,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'same variant merges, different size adds a line, and it persists',
    () async {
      SharedPreferences.setMockInitialValues({});
      final cart = CartController();
      await cart.loadCart();

      await cart.addToCart(_item('M'));
      await cart.addToCart(_item('M', qty: 2));
      await cart.addToCart(_item('L'));

      expect(cart.cartItems.length, 2);
      expect(cart.cartItems.first.quantity, 3);

      final reloaded = CartController();
      await reloaded.loadCart();
      expect(reloaded.cartItems.map((i) => '${i.size}x${i.quantity}'), [
        'Mx3',
        'Lx1',
      ]);
    },
  );
}

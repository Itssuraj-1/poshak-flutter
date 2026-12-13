import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/features/bindings/promo_banner_binding.dart';
import 'package:poshak_flutter/features/cart/controller/cart_controller.dart';
import 'package:poshak_flutter/features/cart/screens/cart_screen.dart';
import 'package:poshak_flutter/features/products/screens/product_detail.dart';
import 'package:poshak_flutter/features/products/screens/product_view.dart';
import 'package:poshak_flutter/features/products/screens/trending_product_view.dart';
import 'package:poshak_flutter/features/user/screens/profile_screen.dart';
import 'package:poshak_flutter/features/wishlist/screens/wishlist_screen.dart';
import 'package:poshak_flutter/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // The default test font is far wider than the real one and overflows rows.
  setUpAll(() async {
    final font = File(
      '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/Roboto-Regular.ttf',
    ).readAsBytesSync();
    await (FontLoader(
      'Roboto',
    )..addFont(Future.value(ByteData.sublistView(font)))).load();
  });

  Future<void> openHome(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    addTearDown(Get.reset);
    SharedPreferences.setMockInitialValues({});
    ControllerBinding().dependencies();
    await tester.pumpWidget(const PoshakApp());
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductView), findsOneWidget);
  }

  for (final (label, screen) in [
    ('Shop', TrendingProductView),
    ('Wishlist', WishlistScreen),
    ('Profile', ProfileScreen),
  ]) {
    testWidgets('$label tab opens its screen', (tester) async {
      await openHome(tester);
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsOneWidget);
    });
  }

  testWidgets('cart icon opens the cart', (tester) async {
    await openHome(tester);
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();
    expect(find.byType(CartScreen), findsOneWidget);
  });

  testWidgets('product opens its details and can be added to the cart', (
    tester,
  ) async {
    await openHome(tester);
    await tester.ensureVisible(find.text('Floral Maxi Dress'));
    await tester.tap(find.text('Floral Maxi Dress'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    await tester.ensureVisible(find.text('Add to Cart'));
    await tester.tap(find.text('Add to Cart'));
    await tester.pumpAndSettle();
    expect(Get.find<CartController>().cartItems, hasLength(1));
  });
}

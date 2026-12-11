import 'package:get/get.dart';
import 'package:poshak_flutter/features/cart/controller/cart_controller.dart';
import 'package:poshak_flutter/features/products/controller/category_controller.dart';
import 'package:poshak_flutter/features/products/controller/product_detail_controller.dart';
import 'package:poshak_flutter/features/products/controller/promo_banner_controller.dart';
import 'package:poshak_flutter/features/products/controller/trending_cloth_controller.dart';
import 'package:poshak_flutter/features/wishlist/controller/wishlist_controller.dart';

class ControllerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<PromoBannerController>(
      PromoBannerController(),
      permanent: true,
    );

    Get.put<CategoryController>(
      CategoryController(),
      permanent: true,
    );

    Get.put<TrendingClothController>(
      TrendingClothController(),
      permanent: true,
    );

    // Product detail controller added by the team.
    Get.put<ProductDetailController>(
      ProductDetailController(),
      permanent: true,
    );

    // Wishlist controller added for your feature.
    Get.put<WishlistController>(
      WishlistController(),
      permanent: true,
    );

    Get.put<CartController>(
      CartController(),
      permanent: true,
    );
  }
}
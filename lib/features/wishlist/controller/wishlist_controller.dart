import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:poshak_flutter/features/products/model/trending_cloth_model.dart';
import 'package:poshak_flutter/features/products/controller/trending_cloth_controller.dart';

class WishlistController extends GetxController {
  final RxList<TrendingClothModel> wishlistItems = <TrendingClothModel>[].obs;

  static const String _wishlistKey = 'wishlist_products';

  @override
  void onInit() {
    super.onInit();
    loadWishlist();
  }

  Future<void> loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final savedNames = prefs.getStringList(_wishlistKey) ?? [];

    final clothController = Get.find<TrendingClothController>();

    wishlistItems.clear();

    for (final product in clothController.cloth) {
      product.isfaviorate = savedNames.contains(product.clothName);

      if (product.isfaviorate) {
        wishlistItems.add(product);
      }
    }
  }

  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    final productNames = wishlistItems
        .map((product) => product.clothName)
        .toList();

    await prefs.setStringList(_wishlistKey, productNames);
  }

  Future<void> addToWishlist(TrendingClothModel product) async {
    if (!wishlistItems.contains(product)) {
      wishlistItems.add(product);
      product.isfaviorate = true;
      await _saveWishlist();
    }
  }

  Future<void> removeFromWishlist(TrendingClothModel product) async {
    wishlistItems.remove(product);
    product.isfaviorate = false;
    await _saveWishlist();
  }

  bool isInWishlist(TrendingClothModel product) {
    return wishlistItems.contains(product);
  }

  Future<void> toggleWishlist(TrendingClothModel product) async {
    if (isInWishlist(product)) {
      await removeFromWishlist(product);
    } else {
      await addToWishlist(product);
    }
  }
}

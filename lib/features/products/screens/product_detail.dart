import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/cart/controller/cart_controller.dart';
import 'package:poshak_flutter/features/cart/screens/cart_screen.dart';
import 'package:poshak_flutter/features/cart/widgets/cart_item_tile.dart';
import 'package:poshak_flutter/features/products/model/trending_cloth_model.dart';
import 'package:poshak_flutter/features/products/controller/product_detail_controller.dart';
import 'package:poshak_flutter/features/user/screens/order/checkout_screen.dart';
import 'package:poshak_flutter/features/wishlist/controller/wishlist_controller.dart';

class ProductDetailScreen extends GetView<ProductDetailController> {
  final TrendingClothModel cloth;

  const ProductDetailScreen({super.key, required this.cloth});

  static const Color primaryColor = Color(0xFF79502F);

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      const Color(0xFFF1E4D6),
      const Color(0xFFF3BBAA),
      const Color(0xFFE98575),
      Colors.black,
    ];
    // Same order as `colors` above; shown in the cart.
    const colorNames = ['Beige', 'Peach', 'Coral', 'Black'];
    final wishlistController = Get.find<WishlistController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF7),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // App Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: Get.back,
                            icon: const Icon(Icons.arrow_back),
                          ),
                          Row(
                            children: [
                              Obx(() {
                                final isFavorite = wishlistController
                                    .isInWishlist(cloth);
                                return IconButton(
                                  onPressed: () async {
                                    await wishlistController.toggleWishlist(
                                      cloth,
                                    );
                                  },
                                  icon: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFavorite
                                        ? Colors.red
                                        : Colors.grey,
                                  ),
                                );
                              }),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.share_outlined),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Product Image
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          cloth.clothImage,
                          height: 340,
                          width: double.infinity,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Name
                          Text(
                            cloth.clothName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          // Price
                          Text(
                            'Rs. ${cloth.rate.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          // Rating
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 19,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                '${cloth.rating}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                ' (${cloth.ratingCount} Reviews)',
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Description
                          const Text(
                            'Lightweight and comfortable summer dress, '
                            'perfect for casual outings and everyday wear.',
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.5,
                              color: Colors.black87,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Size and Color
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Size',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    Obx(
                                      () => Wrap(
                                        spacing: 6,
                                        children: List.generate(
                                          controller.sizes.length,
                                          (index) {
                                            final isSelected =
                                                controller.selectedSize.value ==
                                                index;

                                            return GestureDetector(
                                              onTap: () =>
                                                  controller.selectSize(index),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? primaryColor
                                                      : Colors.white,
                                                  border: Border.all(
                                                    color: Colors.black12,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  controller.sizes[index],
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Color',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    Obx(
                                      () => Wrap(
                                        spacing: 8,
                                        children: List.generate(colors.length, (
                                          index,
                                        ) {
                                          final isSelected =
                                              controller.selectedColor.value ==
                                              index;

                                          return GestureDetector(
                                            onTap: () =>
                                                controller.selectColor(index),
                                            child: Container(
                                              width: 24,
                                              height: 24,
                                              decoration: BoxDecoration(
                                                color: colors[index],
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: isSelected
                                                      ? primaryColor
                                                      : Colors.black12,
                                                  width: isSelected ? 2 : 1,
                                                ),
                                              ),
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // Quantity
                          const Text(
                            'Quantity',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: [
                              _quantityButton(
                                Icons.remove,
                                controller.decreaseQuantity,
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                ),
                                child: Obx(
                                  () => Text(
                                    '${controller.quantity.value}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              _quantityButton(
                                Icons.add,
                                controller.increaseQuantity,
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final size =
                            controller.sizes[controller.selectedSize.value];
                        final color =
                            colorNames[controller.selectedColor.value];
                        await Get.find<CartController>().addToCart(
                          CartItem(
                            id: '${cloth.clothName}|$size|$color',
                            name: cloth.clothName,
                            image: cloth.clothImage,
                            color: color,
                            size: size,
                            price: cloth.rate,
                            quantity: controller.quantity.value,
                          ),
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              duration: const Duration(seconds: 3),
                              backgroundColor: primaryColor,
                              content: Text('${cloth.clothName} added to cart'),
                              persist: false,
                              action: SnackBarAction(
                                label: 'View Cart',
                                textColor: Colors.white,
                                onPressed: () =>
                                    Get.to(() => const CartScreen()),
                              ),
                            ),
                          );
                      },
                      icon: const Icon(Icons.shopping_bag_outlined),
                      label: const Text('Add to Cart'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.to(CheckoutScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF1E5D8),
                        foregroundColor: primaryColor,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Buy Now'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quantityButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 17),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/products/controller/trending_cloth_controller.dart';
import 'package:poshak_flutter/features/products/screens/product_detail.dart';
import 'package:poshak_flutter/features/products/screens/trending_product_view.dart';
import 'package:poshak_flutter/features/wishlist/controller/wishlist_controller.dart';

class TrendingCloth extends StatelessWidget {
  const TrendingCloth({super.key});

  @override
  Widget build(BuildContext context) {
    final clothController = Get.find<TrendingClothController>();
    final wishlistController = Get.find<WishlistController>();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Trending Now",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.to(() => TrendingProductView());
              },
              child: Text(
                "See All",
                style: TextStyle(fontSize: 14, color: AppColors.primaryDark),
              ),
            ),
          ],
        ),
        GridView.builder(
          itemCount: clothController.cloth.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
            childAspectRatio: 0.62,
          ),
          itemBuilder: (context, index) {
            final cloth = clothController.cloth[index];

            return GestureDetector(
              onTap: () {
                Get.to(() => ProductDetailScreen(cloth: cloth));
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            Image.asset(
                              cloth.clothImage,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.fill,
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Obx(() {
                                final isFavourite = wishlistController
                                    .isInWishlist(cloth);

                                return IconButton(
                                  onPressed: () async {
                                    await wishlistController.toggleWishlist(
                                      cloth,
                                    );
                                  },
                                  icon: Icon(
                                    isFavourite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFavourite
                                        ? Colors.red
                                        : Colors.grey,
                                  ),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cloth.clothName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Rs ${cloth.rate.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                cloth.rating.toString(),
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/cart/screens/cart_screen.dart';
import 'package:poshak_flutter/features/products/controller/trending_cloth_controller.dart';
import 'package:poshak_flutter/features/products/screens/product_detail.dart';
import 'package:poshak_flutter/features/products/widget/bottom_navigation.dart';
import 'package:poshak_flutter/features/products/widget/product_button.dart';
import 'package:get/get.dart';

class TrendingProductView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final clothController = Get.find<TrendingClothController>();
    return Scaffold(
      bottomNavigationBar: const BottomNavigation(currentIndex: 1),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Shop",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.to(() => const CartScreen()),
            icon: Icon(
              Icons.shopping_cart_outlined,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.primary.withValues(alpha: 0.1),
                  hintText: "Search for colthes, brands, etc...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                ProductButton(
                  onTap: () {},
                  leadingIcon: Icons.filter_alt_outlined,
                  title: "Filters",
                  isSelected: true,
                ),
                SizedBox(width: 12),
                ProductButton(
                  onTap: () {},
                  title: "Women",
                  trailingIcon: Icons.keyboard_arrow_down,
                ),
                SizedBox(width: 12),
                ProductButton(
                  onTap: () {},
                  leadingIcon: Icons.keyboard_arrow_down,
                  title: "Dresses",
                ),
                SizedBox(width: 12),
                ProductButton(onTap: () {}, leadingIcon: Icons.swap_vert),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "2 product",
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Short by: Nearest",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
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
                    Get.to(ProductDetailScreen(cloth: cloth));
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
                            child: Image.asset(
                              cloth.clothImage,
                              width: double.infinity,
                              fit: BoxFit.fill,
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
        ),
      ),
    );
  }
}

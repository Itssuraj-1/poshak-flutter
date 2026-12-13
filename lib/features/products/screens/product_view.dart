import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/cart/screens/cart_screen.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/notification/widgets/notification_bell.dart';
import 'package:poshak_flutter/features/products/widget/bottom_navigation.dart';
import 'package:poshak_flutter/features/products/widget/promo_banner.dart';
import 'package:poshak_flutter/features/products/widget/shop_by_category.dart';
import 'package:poshak_flutter/features/products/widget/trending_cloth.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.checkroom_outlined,
              color: AppColors.primaryDark,
              size: 45,
            ),
            SizedBox(width: 10),
            Text(
              "Poshak",
              style: TextStyle(
                fontSize: 25,
                color: AppColors.primaryDark,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.search_outlined,
              color: AppColors.primaryDark,
              fontWeight: FontWeight.bold,
            ),
          ),
          const NotificationBell(),
          IconButton(
            onPressed: () => Get.to(() => const CartScreen()),
            icon: Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.primaryDark,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              PromoBanner(),
              SizedBox(height: 12),
              ShopByCategory(),
              TrendingCloth(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(),
    );
  }
}
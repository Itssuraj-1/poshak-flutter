import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/products/screens/product_view.dart';

class BottomNavigation extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      onDestinationSelected: (index) {
        if (index == 1) {
          Get.off(() => const ProductView());
        }
      },
      backgroundColor: Colors.white,
      indicatorColor: AppColors.primary.withValues(alpha: 0.14),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),  
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.shopping_bag_outlined),
          selectedIcon: Icon(Icons.shopping_bag),
          label: 'Shop',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_border),
          selectedIcon: Icon(Icons.favorite),
          label: 'Watchlist',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}

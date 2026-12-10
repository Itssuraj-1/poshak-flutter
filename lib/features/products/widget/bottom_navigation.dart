import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/products/screens/product_view.dart';
import 'package:poshak_flutter/features/user/screens/profile_screen.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;

  const BottomNavigation({super.key, this.currentIndex = 0});

  void _onSelected(int index) {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        Get.offAll(() => const ProductView(),
            transition: Transition.noTransition);
        break;
      case 1:
        // TODO (Biplov): open the Shop page
        break;
      case 2:
        // TODO (Suyog): open the Wishlist page
        break;
      case 3:
        Get.offAll(() => const ProfileScreen(),
            transition: Transition.noTransition);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: _onSelected,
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
          label: 'Wishlist',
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
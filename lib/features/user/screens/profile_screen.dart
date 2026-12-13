import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/products/widget/bottom_navigation.dart';
import 'package:poshak_flutter/features/user/screens/order/order_history_screen.dart';
import 'package:poshak_flutter/features/wishlist/screens/wishlist_screen.dart';
import 'package:poshak_flutter/features/wishlist/wishlist_binding.dart';
import 'package:poshak_flutter/features/notification/screens/notification_screen.dart';

import '../../../core/theme/app_colors.dart';
import 'login_screen.dart';
import 'personal_info_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDark,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: AppColors.primaryDark,
            ),
            onPressed: () => Get.to(() => const NotificationScreen()),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavigation(currentIndex: 3),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      'S',
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Suraj Thapa',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'suraj@example.com',
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Menu
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  _menuTile(Icons.person_outline, 'Personal Information', () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PersonalInfoScreen(),
                      ),
                    );
                  }),
                  const Divider(height: 1),
                  _menuTile(Icons.shopping_bag_outlined, 'My Orders', () {
                    Get.to(() => const OrderHistoryScreen());
                  }),
                  const Divider(height: 1),
                  _menuTile(Icons.favorite_border, 'Wishlist', () {
                    Get.to(
                      () => const WishlistScreen(),
                      binding: WishlistBinding(),
                    );
                  }),
                  const Divider(height: 1),
                  _menuTile(Icons.logout, 'Logout', () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  }, isLogout: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuTile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isLogout = false,
  }) {
    final color = isLogout ? Colors.red.shade700 : AppColors.textDark;
    return ListTile(
      leading: Icon(icon, color: isLogout ? color : AppColors.primary),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, color: color),
      ),
      trailing: isLogout
          ? null
          : const Icon(Icons.chevron_right, color: AppColors.textGrey),
      onTap: onTap,
    );
  }
}
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/products/widget/bottom_navigation.dart';

import '../controller/wishlist_controller.dart';
import 'package:poshak_flutter/features/notification/widgets/notification_bell.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WishlistController controller = Get.find<WishlistController>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Wishlist'), centerTitle: true,actions: const [NotificationBell()],),
      bottomNavigationBar: const BottomNavigation(currentIndex: 2),
      body: Obx(() {
        if (controller.wishlistItems.isEmpty) {
          return const Center(
            child: Text(
              'Your Wishlist is Empty',
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.wishlistItems.length,
          itemBuilder: (context, index) {
            final product = controller.wishlistItems[index];

            return ListTile(
              leading: Image.asset(
                product.clothImage,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(product.clothName),
              subtitle: Text('Rs. ${product.rate.toStringAsFixed(0)}'),
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () async {
                  await controller.removeFromWishlist(product);
                },
              ),
            );
          },
        );
      }),
    );
  }
}

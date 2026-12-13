import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/products/controller/category_controller.dart';

class ShopByCategory extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.find<CategoryController>();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Shop by Category",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                "See All",
                style: TextStyle(fontSize: 14, color: AppColors.primaryDark),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 105,
          child: ListView.builder(
            itemCount: categoryController.categories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final category = categoryController.categories[index];

              return Obx(() {
                final isSelected =
                    categoryController.selectedCategory.value == index;
                return GestureDetector(
                  onTap: () {
                    categoryController.selectCategory(index);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 80,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5EDE5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF754323)
                              : Colors.transparent,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            category.icon,
                            size: 35,
                            color: const Color(0xFF754323),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            category.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              });
            },
          ),
        ),
      ],
    );
  }
}

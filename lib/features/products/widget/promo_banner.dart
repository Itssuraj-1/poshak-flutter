import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';
import 'package:poshak_flutter/features/products/controller/promo_banner_controller.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final bannerController = Get.find<PromoBannerController>();
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.10),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: PageView.builder(
              controller: bannerController.pageController,
              onPageChanged: bannerController.onIndexChange,
              itemCount: bannerController.banner.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  height: 230,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      bannerController.banner[index],
                      fit: BoxFit.fill,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 12),
        Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(bannerController.banner.length, (index) {
              final isSelected = bannerController.pageIndex.value == index;
              return Padding(
                padding: EdgeInsets.all(2),
                child: Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? AppColors.textDark
                        : AppColors.primary.withValues(alpha: .4),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

class PromoBannerController extends GetxController {
  final PageController pageController = PageController();

  final RxInt pageIndex = 0.obs;

  final List<String> banner = [
    'asset/image/banner_01.png',
    'asset/image/banner_02.png',
    'asset/image/banner_03.png',
  ];

  void onIndexChange(int index) {
    pageIndex.value = index;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

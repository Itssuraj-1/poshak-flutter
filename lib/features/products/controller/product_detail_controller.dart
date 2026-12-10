import 'package:get/get.dart';

class ProductDetailController extends GetxController {
  final RxInt selectedSize = 1.obs;
  final RxInt selectedColor = 0.obs;
  final RxInt quantity = 1.obs;

  final List<String> sizes = ['S', 'M', 'L', 'XL'];

  void selectSize(int index) {
    selectedSize.value = index;
  }

  void selectColor(int index) {
    selectedColor.value = index;
  }

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }
}

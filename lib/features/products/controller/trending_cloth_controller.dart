import 'package:get/get.dart';
import 'package:poshak_flutter/features/products/model/trending_cloth_model.dart';

class TrendingClothController extends GetxController {
  final RxInt isSelected = 0.obs;

  final List<TrendingClothModel> cloth = [
    TrendingClothModel(
      clothImage: "asset/image/trending_01.jpg",
      clothName: "Floral Maxi Dress",
      rate: 1999,
      rating: 4.6,
      ratingCount: 320,
    ),
    TrendingClothModel(
      clothImage: "asset/image/trending-02.jpg",
      clothName: "Cotton Kurtha Set",
      rate: 1499,
      rating: 4.4,
      ratingCount: 210,
    ),
  ];

  void selectedCloth(int index) {
    isSelected.value = index;
  }
}

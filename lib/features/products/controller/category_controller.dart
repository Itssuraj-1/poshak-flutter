import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/products/model/category_model.dart';

class CategoryController extends GetxController{
  final RxInt selectedCategory = 0.obs;

  final List<CategoryModel> categories = [
    CategoryModel(
      name: 'Dresses',
      icon: Icons.checkroom_outlined,
    ),
    CategoryModel(
      name: 'Tops',
      icon: Icons.checkroom,
    ),
    CategoryModel(
      name: 'Bottoms',
      icon: Icons.straighten,
    ),
    CategoryModel(
      name: 'Kurtas',
      icon: Icons.dry_cleaning_outlined,
    ),
    CategoryModel(
      name: 'Accessories',
      icon: Icons.shopping_bag_outlined,
    ),
  ];

   void selectCategory(int index) {
    selectedCategory.value = index;
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/bindings/promo_banner_binding.dart';
import 'core/theme/app_theme.dart';
import 'features/user/screens/login_screen.dart';

void main() => runApp(const PoshakApp());

class PoshakApp extends StatelessWidget {
  const PoshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Poshak',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: ControllerBinding(),
      home: const LoginScreen(),
    );
  }
}
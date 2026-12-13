import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:poshak_flutter/features/bindings/promo_banner_binding.dart';

import 'core/theme/app_theme.dart';
import 'features/user/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ControllerBinding().dependencies();
  runApp(const PoshakApp());
}

class PoshakApp extends StatelessWidget {
  const PoshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Not GetMaterialApp: GetX still uses flutter/material.dart, whose theme and
    // ScaffoldMessenger are invisible to material_ui widgets.
    return MaterialApp(
      navigatorKey: Get.key,
      navigatorObservers: [GetObserver(null, Get.routing)],
      title: 'Poshak',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginScreen(),
    );
  }
}

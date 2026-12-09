import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/user/screens/login_screen.dart';

void main() => runApp(const PoshakApp());

class PoshakApp extends StatelessWidget {
  const PoshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poshak',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const LoginScreen(),
    );
  }
}
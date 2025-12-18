import 'package:flutter/material.dart';
import 'package:social_dining/theme/app_theme.dart';
import 'package:social_dining/screens/splash_screen.dart';

void main() {
  runApp(const SocialDiningApp());
}

class SocialDiningApp extends StatelessWidget {
  const SocialDiningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Dining',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}

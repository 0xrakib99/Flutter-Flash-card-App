import 'package:flash_cards/screens/bottom_nav_screen.dart';
import 'package:flash_cards/translations/app_translations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard App',
      translations: AppTranslations(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF582493),
      ),
      home: BottomNavScreen(),
    );
  }
}




import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageDropdown extends StatefulWidget {
  const LanguageDropdown({super.key});

  @override
  State<LanguageDropdown> createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<LanguageDropdown> {
  String selectedLanguage = 'English';

  void _changeLanguage(String value) {
    setState(() => selectedLanguage = value);
    if (value == 'English') {
      Get.updateLocale(const Locale('en', 'US'));
    } else {
      Get.updateLocale(const Locale('bn', 'BD'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: _changeLanguage,
      color: const Color(0xFF7545A5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      offset: const Offset(0, 45),
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'English',
          child: Text(
            '🇺🇸  English',
            style: TextStyle(color: Colors.white),
          ),
        ),
        const PopupMenuItem(
          value: 'Bangla',
          child: Text(
            '🇧🇩  বাংলা',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF7545A5),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              selectedLanguage == 'English' ? '🇺🇸' : '🇧🇩',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(width: 6),
            Text(
              selectedLanguage == 'English' ? 'English' : 'বাংলা',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 5),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.white70,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}


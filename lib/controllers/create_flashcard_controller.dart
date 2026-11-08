
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateDeckController extends GetxController {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final selectedCategory = 'English'.obs;

  final categories = [
    'English',
    'Science',
    'Mathematics',
    'Technology',
    'History',
    'General Knowledge',
  ];

  final RxList<Map<String, dynamic>> decks =
      <Map<String, dynamic>>[].obs;

  void createDeck() {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    if (title.isEmpty) {
      Get.snackbar('Required', 'Please enter deck title');
      return;
    }

    decks.add({
      'title': title,
      'description': description,
      'category': selectedCategory.value,
      'cards': 0,
      'createdAt': DateTime.now(),
    });

    titleController.clear();
    descriptionController.clear();
    selectedCategory.value = 'English';

    Get.back();

    Get.snackbar(
      'Success',
      'Your deck has been created!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}

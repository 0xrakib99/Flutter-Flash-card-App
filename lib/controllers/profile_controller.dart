
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  final userName = 'Rakib Al Hasan'.obs;
  final email = 'rakib@example.com'.obs;

  final isReminderEnabled = true.obs;

  final totalDecks = 12.obs;
  final totalCards = 85.obs;
  final totalFavorites = 18.obs;

  @override
  void onInit() {
    super.onInit();

    nameController.text = userName.value;
    emailController.text = email.value;
  }

  void editProfile() {
    nameController.text = userName.value;
    emailController.text = email.value;

    Get.dialog(
      AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: saveProfile,
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void saveProfile() {
    final name = nameController.text.trim();
    final userEmail = emailController.text.trim();

    if (name.isEmpty || userEmail.isEmpty) {
      Get.snackbar('Required', 'Please fill all fields');
      return;
    }

    if (!GetUtils.isEmail(userEmail)) {
      Get.snackbar('Invalid Email', 'Please enter a valid email');
      return;
    }

    userName.value = name;
    email.value = userEmail;

    Get.back();

    Get.snackbar(
      'Success',
      'Profile updated successfully',
    );
  }

  void toggleReminder(bool value) {
    isReminderEnabled.value = value;
  }

  void aboutApp() {
    Get.dialog(
      AlertDialog(
        title: const Text('About Flashcard App'),
        content: const Text(
          'Flashcard App helps you learn, memorize '
              'and improve your knowledge through flashcards.\n\n'
              'Version 1.0.0',
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text(
          'Are you sure you want to logout?',
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();

              Get.snackbar(
                'Logout',
                'Connect Firebase Authentication to complete logout.',
              );
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    super.onClose();
  }
}

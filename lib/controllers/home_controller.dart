
import 'package:get/get.dart';

class HomeController extends GetxController {
  // Daily Study Goal
  final int dailyGoal = 20;

  final RxInt completedToday = 12.obs;

  // Statistics
  final RxInt totalFlashcards = 120.obs;
  final RxInt learnedFlashcards = 85.obs;

  // Daily Progress
  double get progress =>
      completedToday.value / dailyGoal;

  // Remaining Cards
  int get remainingCards =>
      (dailyGoal - completedToday.value).clamp(0, dailyGoal);

  // Popular Categories
  final List<Map<String, dynamic>> categories = [
    {
      'title': 'English Vocabulary',
      'subtitle': '50 Flashcards',
      'icon': 'translate',
    },
    {
      'title': 'Science',
      'subtitle': '30 Flashcards',
      'icon': 'science',
    },
    {
      'title': 'Mathematics',
      'subtitle': '25 Flashcards',
      'icon': 'calculate',
    },
    {
      'title': 'Programming',
      'subtitle': '15 Flashcards',
      'icon': 'code',
    },
  ];

  // Complete One Card
  void completeCard() {
    if (completedToday.value < dailyGoal) {
      completedToday.value++;
      learnedFlashcards.value++;
    }
  }

  // Reset Daily Progress
  void resetDailyProgress() {
    completedToday.value = 0;
  }

  // Refresh Home Data
  void refreshHome() {
    update();
  }
}

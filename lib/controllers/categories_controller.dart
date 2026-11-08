import 'package:get/get.dart';
import '../ models/category_model.dart';

class CategoriesController extends GetxController {
  final selectedCategory = 'All'.obs;

  final List<String> categories = [
    'All',
    'English',
    'Science',
    'Mathematics',
    'Technology',
    'History',
    'General Knowledge',
  ];

  final List<CategoryItem> categoryData = [
    CategoryItem(
      title: 'English Vocabulary',
      subtitle: 'Learn daily English words',
      category: 'English',
      cards: 120,
      icon: 'english',
    ),
    CategoryItem(
      title: 'Basic Grammar',
      subtitle: 'Improve your grammar',
      category: 'English',
      cards: 80,
      icon: 'grammar',
    ),
    CategoryItem(
      title: 'General Science',
      subtitle: 'Explore the world of science',
      category: 'Science',
      cards: 100,
      icon: 'science',
    ),
    CategoryItem(
      title: 'Physics',
      subtitle: 'Learn physics concepts',
      category: 'Science',
      cards: 75,
      icon: 'physics',
    ),
    CategoryItem(
      title: 'Mathematics',
      subtitle: 'Practice math formulas',
      category: 'Mathematics',
      cards: 90,
      icon: 'math',
    ),
    CategoryItem(
      title: 'Computer Basics',
      subtitle: 'Learn computer fundamentals',
      category: 'Technology',
      cards: 65,
      icon: 'computer',
    ),
    CategoryItem(
      title: 'World History',
      subtitle: 'Explore historical events',
      category: 'History',
      cards: 50,
      icon: 'history',
    ),
    CategoryItem(
      title: 'General Knowledge',
      subtitle: 'Expand your knowledge',
      category: 'General Knowledge',
      cards: 150,
      icon: 'knowledge',
    ),
  ];

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  List<CategoryItem> get filteredCategories {
    if (selectedCategory.value == 'All') {
      return categoryData;
    }
    return categoryData
        .where((item) => item.category == selectedCategory.value)
        .toList();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/categories_controller.dart';
import 'flashcard_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'LanguageDropdown.dart';
class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final CategoriesController controller = Get.put(CategoriesController());

  final Color primaryColor = const Color(0xFF582493);
  final Color backgroundColor = const Color(0xFFF6F5FC);

  IconData getIcon(String icon) {
    switch (icon) {
      case 'english':
        return Icons.menu_book_rounded;
      case 'grammar':
        return Icons.spellcheck_rounded;
      case 'science':
        return Icons.science_rounded;
      case 'physics':
        return Icons.bolt_rounded;
      case 'math':
        return Icons.calculate_rounded;
      case 'computer':
        return Icons.computer_rounded;
      case 'history':
        return Icons.history_edu_rounded;
      default:
        return Icons.lightbulb_rounded;
    }
  }

  Color getColor(String icon) {
    switch (icon) {
      case 'english':
        return const Color(0xFF4C6EF5);
      case 'grammar':
        return const Color(0xFF00C9A7);
      case 'science':
        return const Color(0xFFFA5252);
      case 'physics':
        return const Color(0xFFFF9F43);
      case 'math':
        return const Color(0xFFB53471);
      case 'computer':
        return const Color(0xFF582493);
      case 'history':
        return const Color(0xFF1E90FF);
      default:
        return primaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: primaryColor),
              child: const Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              trailing: LanguageDropdown(),
              onTap: () {},
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Categories',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search_rounded,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Banner
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      primaryColor,
                      const Color(0xFF8954C8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Explore Categories 📚',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Discover flashcards and improve your learning.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Category Horizontal Filter
            SizedBox(
              height: 45,
              child: Obx(() {
                // Read reactive value here for tracking
                final currentSelected = controller.selectedCategory.value;

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
                    final category = controller.categories[index];
                    final isSelected = currentSelected == category;

                    return GestureDetector(
                      onTap: () => controller.selectCategory(category),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? primaryColor : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isSelected
                                ? primaryColor
                                : Colors.grey.shade200,
                          ),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 22),

            // Section Title & Counter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'All Collections',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Obx(() {
                    // Read reactive value here for tracking counter update
                    final currentSelected = controller.selectedCategory.value;
                    final count = currentSelected == 'All'
                        ? controller.categoryData.length
                        : controller.categoryData
                        .where((item) => item.category == currentSelected)
                        .length;

                    return Text(
                      '$count Collections',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Category Grid View
            Expanded(
              child: Obx(() {
                // Read reactive value here directly so Obx tracks changes
                final currentSelected = controller.selectedCategory.value;

                final items = currentSelected == 'All'
                    ? controller.categoryData
                    : controller.categoryData
                    .where((item) => item.category == currentSelected)
                    .toList();

                if (items.isEmpty) {
                  return const Center(
                    child: Text('No categories found'),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.95,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FlashcardScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.grey.shade100,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 48,
                              width: 48,
                              decoration: BoxDecoration(
                                color: getColor(item.icon).withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(14),
                              ),
                                child: Icon(
                                  getIcon(item.icon),
                                  color: getColor(item.icon),
                                  size: 25,
                                ),
                            ),
                            const Spacer(),
                            Text(
                              item.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              item.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Icon(
                                  Icons.style_rounded,
                                  size: 15,
                                  color: getColor(item.icon),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '${item.cards} Cards',
                                  style: TextStyle(
                                color: getColor(item.icon),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}


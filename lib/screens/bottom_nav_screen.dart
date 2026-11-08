import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/. bottom_nav_controller.dart';
import 'categories_screen.dart';
import 'flashcard_screen.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final BottomNavController controller =
  Get.put(BottomNavController(), permanent: true);

  final Color primaryColor = const Color(0xFF582493);

  final List<Widget> screens = [
    CategoriesScreen(),
    FlashcardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final index = controller.selectedIndex.value;

      return Scaffold(
        backgroundColor: const Color(0xFFF7F6FB),

        body: IndexedStack(
          index: index,
          children: screens,
        ),

        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(25),
            ),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.10),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),

          child: SafeArea(
            child: NavigationBar(
              height: 75,
              elevation: 0,
              backgroundColor: Colors.transparent,

              selectedIndex: index,

              indicatorColor:
              primaryColor.withOpacity(0.12),

              onDestinationSelected: (index) {
                controller.changeTab(index);
              },

              destinations: [
                NavigationDestination(
                  icon: const Icon(
                    Icons.grid_view_rounded,
                    color: Colors.grey,
                  ),
                  selectedIcon: Icon(
                    Icons.grid_view_rounded,
                    color: primaryColor,
                    size: 28,
                  ),
                  label: 'Categories',
                ),

                NavigationDestination(
                  icon: const Icon(
                    Icons.style_outlined,
                    color: Colors.grey,
                  ),
                  selectedIcon: Icon(
                    Icons.style_rounded,
                    color: primaryColor,
                    size: 28,
                  ),
                  label: 'Cards',
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}



import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import 'deck_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final name = c.profileName.value;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 44,
              child: Text(
                name.isEmpty ? '?' : name[0].toUpperCase(),
                style: const TextStyle(fontSize: 36),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              name.isEmpty ? 'name_hint'.tr : name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.menu_book_outlined),
                  title: Text('total_words'.tr),
                  trailing: Text('${c.totalWords}'),
                ),
                ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text('learned'.tr),
                  trailing: Text('${c.learnedCount}'),
                ),
                ListTile(
                  leading: const Icon(Icons.favorite_border),
                  title: Text('favorites'.tr),
                  trailing: Text('${c.favorites.length}'),
                ),
                ListTile(
                  leading: const Icon(Icons.local_fire_department_outlined),
                  title: Text('streak'.tr),
                  trailing: Text('${c.streak} ${'days'.tr}'),
                ),
                ListTile(
                  leading: const Icon(Icons.quiz_outlined),
                  title: Text('quiz_history'.tr),
                  trailing: Text('${c.quizHistory.length}'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'my_decks'.tr,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              TextButton.icon(
                onPressed: () => showDeckNameDialog(),
                icon: const Icon(Icons.add),
                label: Text('create_deck'.tr),
              ),
            ],
          ),
          if (c.decks.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('empty_deck'.tr),
            )
          else
            for (final deck in c.decks)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.style_outlined),
                  title: Text(deck.name),
                  subtitle: Text('${deck.cards.length} ${'words'.tr}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Get.to(() => DeckScreen(deckId: deck.id)),
                ),
              ),
        ],
      );
    });
  }
}

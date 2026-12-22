import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../models.dart';

IconData categoryIcon(String key) => switch (key) {
  'daily' => Icons.wb_sunny_outlined,
  'food' => Icons.restaurant_outlined,
  'travel' => Icons.flight_outlined,
  'education' => Icons.school_outlined,
  'technology' => Icons.computer_outlined,
  'nature' => Icons.park_outlined,
  'health' => Icons.favorite_border,
  'business' => Icons.work_outline,
  'verbs' => Icons.directions_run,
  'adjectives' => Icons.palette_outlined,
  _ => Icons.style_outlined,
};

String categoryName(Category c) =>
    Get.locale?.languageCode == 'en' ? c.nameEn : c.nameBn;

class WordTile extends StatelessWidget {
  final WordCard card;
  final VoidCallback? onTap;
  const WordTile({super.key, required this.card, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final fav = c.isFavorite(card.id);
      final known = c.isKnown(card.id);
      return ListTile(
        leading: CircleAvatar(
          child: Text(card.word.isEmpty ? '?' : card.word[0].toUpperCase()),
        ),
        title: Row(
          children: [
            Flexible(child: Text(card.word, overflow: TextOverflow.ellipsis)),
            if (known) ...[
              const SizedBox(width: 6),
              const Icon(Icons.check_circle, size: 16, color: Colors.green),
            ],
          ],
        ),
        subtitle: Text(
          card.pos.isEmpty ? card.meaning : '${card.meaning} • ${card.pos}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.volume_up_outlined),
              tooltip: 'listen'.tr,
              onPressed: () => c.speak(card.word),
            ),
            IconButton(
              icon: Icon(
                fav ? Icons.favorite : Icons.favorite_border,
                color: fav ? Colors.red : null,
              ),
              onPressed: () => c.toggleFavorite(card.id),
            ),
          ],
        ),
        onTap: onTap,
      );
    });
  }
}

Future<bool> confirmDialog(String title, String message) async {
  final result = await Get.dialog<bool>(
    AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: false),
          child: Text('cancel'.tr),
        ),
        FilledButton(
          onPressed: () => Get.back(result: true),
          child: Text('delete'.tr),
        ),
      ],
    ),
  );
  return result ?? false;
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  const EmptyState({super.key, required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

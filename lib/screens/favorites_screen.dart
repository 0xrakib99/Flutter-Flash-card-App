import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../widgets/common.dart';
import 'study_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final favs = c.favoriteCards;
      if (favs.isEmpty) {
        return EmptyState(
          icon: Icons.favorite_border,
          message: 'no_favorites'.tr,
        );
      }
      return ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: () =>
                  Get.to(() => StudyScreen(title: 'favorites'.tr, cards: favs)),
              icon: const Icon(Icons.play_arrow),
              label: Text('${'study_favorites'.tr} (${favs.length})'),
            ),
          ),
          for (var i = 0; i < favs.length; i++) ...[
            WordTile(
              card: favs[i],
              onTap: () => Get.to(
                () => StudyScreen(
                  title: 'favorites'.tr,
                  cards: favs,
                  startIndex: i,
                ),
              ),
            ),
            const Divider(height: 1),
          ],
        ],
      );
    });
  }
}

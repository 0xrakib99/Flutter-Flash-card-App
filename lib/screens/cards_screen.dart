import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/words.dart';
import '../widgets/common.dart';
import 'deck_screen.dart';
import 'study_screen.dart';

class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  String _query = '';
  String? _categoryId; // null = all
  int _verbShuffleSeed = DateTime.now().millisecondsSinceEpoch;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final searching = _query.trim().isNotEmpty;
      var results = searching
          ? c.search(_query)
          : (_categoryId == null ? c.all : c.cardsInCategory(_categoryId!));
      // Verb category is এলোমেলো (shuffled) every time it is opened;
      // the shuffle button below reshuffles it.
      if (!searching && _categoryId == 'verb') {
        results = [...results]..shuffle(Random(_verbShuffleSeed));
      }
      // Adjective category is shuffled from the AppBar shuffle
      // icon beside the Degree premium icon (shell AppBar).
      if (!searching && _categoryId == 'adjective') {
        results = [...results]..shuffle(Random(c.cardsShuffleSeed.value));
      }
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SearchBar(
              hintText: 'search_hint'.tr,
              leading: const Icon(Icons.search),
              onChanged: (v) => setState(() {
                _query = v;
                c.cardsSearching.value = v.trim().isNotEmpty;
              }),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                ChoiceChip(
                  label: Text('all_categories'.tr),
                  selected: _categoryId == null && !searching,
                  onSelected: (_) => setState(() {
                    _categoryId = null;
                    c.cardsCategoryId.value = null;
                  }),
                ),
                const SizedBox(width: 8),
                for (final cat in categories) ...[
                  ChoiceChip(
                    avatar: Icon(categoryIcon(cat.icon), size: 18),
                    label: Text(categoryName(cat)),
                    selected: _categoryId == cat.id && !searching,
                    onSelected: (_) => setState(() {
                      _categoryId = cat.id;
                      c.cardsCategoryId.value = cat.id;
                      if (cat.id == 'verb') {
                        _verbShuffleSeed =
                            DateTime.now().millisecondsSinceEpoch;
                      }
                    }),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          if (!searching && _categoryId == 'verb')
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => setState(
                        () => _verbShuffleSeed =
                            DateTime.now().millisecondsSinceEpoch + 1,
                      ),
                      icon: const Icon(Icons.shuffle),
                      label: Text('shuffle'.tr),
                    ),
                  ),
                ],
              ),
            ),
          if (!searching && _categoryId != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: FilledButton.icon(
                onPressed: results.isEmpty
                    ? null
                    : () => Get.to(
                        () => StudyScreen(
                          title: categoryName(
                            categories.firstWhere((x) => x.id == _categoryId),
                          ),
                          cards: results,
                        ),
                      ),
                icon: const Icon(Icons.play_arrow),
                label: Text('${'study'.tr} (${results.length})'),
              ),
            ),
          Expanded(
            child: results.isEmpty
                ? EmptyState(icon: Icons.search_off, message: 'no_results'.tr)
                : ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final card = results[i];
                      return WordTile(
                        card: card,
                        onTap: () {
                          if (card.isCustom && card.deckId != null) {
                            Get.to(() => DeckScreen(deckId: card.deckId!));
                          } else {
                            Get.to(
                              () => StudyScreen(
                                title: card.word,
                                cards: results,
                                startIndex: i,
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      );
    });
  }
}

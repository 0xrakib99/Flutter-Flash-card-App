import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/words.dart';
import '../widgets/common.dart';
import 'deck_screen.dart';
import 'quiz_screen.dart';
import 'study_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final goal = c.dailyGoal.value;
      final today = c.todayCount;
      final name = c.profileName.value;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            name.isEmpty ? '${'hello'.tr} 👋' : '${'hello'.tr}, $name 👋',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'today_goal'.tr,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text('$today / $goal'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: goal == 0 ? 0 : (today / goal).clamp(0.0, 1.0),
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    today >= goal
                        ? 'goal_reached'.tr
                        : 'keep_going'.trParams({'left': '${goal - today}'}),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _StatCard(
                icon: Icons.menu_book_outlined,
                value: '${c.totalWords}',
                label: 'total_words'.tr,
              ),
              _StatCard(
                icon: Icons.check_circle_outline,
                value: '${c.learnedCount}',
                label: 'learned'.tr,
              ),
              _StatCard(
                icon: Icons.local_fire_department_outlined,
                value: '${c.streak}',
                label: 'streak'.tr,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    // Continue with words not yet known first.
                    final unknown =
                        c.all.where((w) => !c.isKnown(w.id)).toList()
                          ..shuffle();
                    final pool = unknown.isEmpty
                        ? c.all
                        : unknown.take(20).toList();
                    Get.to(
                      () =>
                          StudyScreen(title: 'continue_study'.tr, cards: pool),
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: Text('continue_study'.tr),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Get.to(() => const QuizSetupScreen()),
                  icon: const Icon(Icons.quiz_outlined),
                  label: Text('start_quiz'.tr),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('categories'.tr, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.55,
            ),
            itemCount: categories.length,
            itemBuilder: (_, i) {
              final cat = categories[i];
              final total = c.cardsInCategory(cat.id).length;
              final learned = c.learnedInCategory(cat.id);
              final accent = categoryColor(cat.id);
              final dark = Theme.of(context).brightness == Brightness.dark;
              return Card(
                clipBehavior: Clip.antiAlias,
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: dark
                          ? [
                              accent.withValues(alpha: 0.55),
                              accent.withValues(alpha: 0.22),
                            ]
                          : [
                              accent.withValues(alpha: 0.22),
                              accent.withValues(alpha: 0.08),
                            ],
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Get.to(
                      () => StudyScreen(
                        title: categoryName(cat),
                        cards: c.cardsInCategory(cat.id),
                        shuffleOnOpen: cat.id == 'verb',
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(categoryIcon(cat.icon), color: accent, size: 28),
                          const SizedBox(height: 6),
                          Text(
                            categoryName(cat),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          Text(
                            '$learned / $total ${'words'.tr}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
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

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 4),
              Text(value, style: Theme.of(context).textTheme.titleLarge),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

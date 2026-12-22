import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/words.dart';
import '../services/store.dart';
import '../widgets/common.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Obx(() {
      final now = DateTime.now();
      final last7 = List.generate(7, (i) {
        final d = DateTime(
          now.year,
          now.month,
          now.day,
        ).subtract(Duration(days: 6 - i));
        return (d, c.studyDays[dayKey(d)] ?? 0);
      });
      final maxCount = last7
          .map((e) => e.$2)
          .fold<int>(1, (a, b) => a > b ? a : b);
      final total = c.totalWords;
      final learned = c.learnedCount;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${'learned'.tr}: $learned / $total',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: total == 0 ? 0 : learned / total,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${'streak'.tr}: ${c.streak} ${'days'.tr}'),
                      Text(
                        '${'today_goal'.tr}: ${c.todayCount} / ${c.dailyGoal.value}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('last_7_days'.tr, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final (date, count) in last7)
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$count',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            height: 80 * (count / maxCount) + 4,
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${date.day}/${date.month}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'category_progress'.tr,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final cat in categories)
            Card(
              child: ListTile(
                leading: Icon(categoryIcon(cat.icon)),
                title: Text(categoryName(cat)),
                subtitle: LinearProgressIndicator(
                  value: c.cardsInCategory(cat.id).isEmpty
                      ? 0
                      : c.learnedInCategory(cat.id) /
                            c.cardsInCategory(cat.id).length,
                ),
                trailing: Text(
                  '${c.learnedInCategory(cat.id)}/${c.cardsInCategory(cat.id).length}',
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            'quiz_history'.tr,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (c.quizHistory.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text('no_quiz_yet'.tr),
            )
          else
            for (final q in c.quizHistory.reversed.take(10))
              Card(
                child: ListTile(
                  leading: const Icon(Icons.quiz_outlined),
                  title: Text('${q.score} / ${q.total}'),
                  subtitle: Text(
                    _formatDate(DateTime.fromMillisecondsSinceEpoch(q.dateMs)),
                  ),
                ),
              ),
        ],
      );
    });
  }

  String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} '
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}

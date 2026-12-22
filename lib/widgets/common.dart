import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/verb_examples.dart';
import '../data/verb_forms.dart';
import '../models.dart';

/// App bar used on every main screen: the app logo sits in the exact
/// center at the top with the screen title below it, and the settings
/// gear (when [onSettings] is given) stays on the right. Extra
/// [actions] (shuffle, edit, ...) also go on the right.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget> actions;
  final VoidCallback? onSettings;
  const AppAppBar({
    super.key,
    required this.title,
    this.actions = const [],
    this.onSettings,
  });

  @override
  Size get preferredSize => const Size.fromHeight(88);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 88,
      centerTitle: true,
      // flexibleSpace keeps the logo at the exact horizontal center,
      // independent of the back button / action widths.
      flexibleSpace: SafeArea(
        child: IgnorePointer(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 64),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/icon.png',
                      key: const ValueKey('appbar-logo'),
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      actions: [
        ...actions,
        if (onSettings != null)
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'settings'.tr,
            onPressed: onSettings,
          ),
      ],
    );
  }
}

/// Everything about one verb on a single card: the verb, its Bangla
/// meaning, the Present (V1) / Past (V2) / Past Participle (V3) /
/// V+ing forms table, and 5 example sentences using all forms
/// (present, past, have + past participle, continuous, future)
/// each with its Bangla translation.
/// The parent provides scrolling.
class VerbCardDetails extends StatelessWidget {
  final WordCard card;
  final void Function(String text) onSpeak;
  const VerbCardDetails({super.key, required this.card, required this.onSpeak});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final forms = verbFormsByWord[card.word];
    final examples = verbExamplesByWord[card.word] ?? const <VerbExample>[];
    final formCells = <(String, String)>[
      ('form_present'.tr, forms?.v1 ?? card.word),
      ('form_past'.tr, forms?.v2 ?? ''),
      ('form_past_participle'.tr, forms?.v3 ?? ''),
      ('form_ing'.tr, forms?.vIng ?? ''),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const SizedBox(width: 48),
            Expanded(
              child: Text(
                card.word,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            IconButton.filledTonal(
              icon: const Icon(Icons.volume_up),
              tooltip: 'listen'.tr,
              onPressed: () => onSpeak(
                [
                  card.word,
                  if (forms != null)
                    '${forms.v1}, ${forms.v2}, ${forms.v3}, ${forms.vIng}',
                  ...examples.map((e) => e.english),
                ].join('. '),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          card.meaning,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: scheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: scheme.outlineVariant),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (label, value) in formCells)
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          value,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'examples_5'.tr,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        for (var i = 0; i < examples.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: scheme.primaryContainer,
                child: Text(
                  '${i + 1}',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      examples[i].english,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      examples[i].bangla,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: scheme.primary),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up_outlined),
                tooltip: 'listen'.tr,
                onPressed: () => onSpeak(examples[i].english),
              ),
            ],
          ),
          if (i < examples.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

IconData categoryIcon(String key) => switch (key) {
  'noun' => Icons.label_outlined,
  'pronoun' => Icons.person_outline,
  'verb' => Icons.directions_run,
  'adjective' => Icons.palette_outlined,
  'adverb' => Icons.speed_outlined,
  'preposition' => Icons.place_outlined,
  'conjunction' => Icons.link_outlined,
  'interjection' => Icons.campaign_outlined,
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
          verbFormsByWord[card.word] != null
              ? '${card.meaning} • ${verbFormsByWord[card.word]!.v2} • '
                    '${verbFormsByWord[card.word]!.v3} • '
                    '${verbFormsByWord[card.word]!.vIng}'
              : (card.pos.isEmpty
                    ? card.meaning
                    : '${card.meaning} • ${card.pos}'),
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

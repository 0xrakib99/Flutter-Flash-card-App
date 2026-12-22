import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/verb_examples.dart';
import '../data/verb_forms.dart';
import '../models.dart';

/// App bar used on every main screen: only the screen title text,
/// centered. No app icon/logo. Extra [actions] and the settings gear
/// (when [onSettings] is given) stay on the right.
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
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      // flexibleSpace keeps the title text at the exact horizontal
      // center, independent of back button / action widths.
      flexibleSpace: SafeArea(
        child: IgnorePointer(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 96),
              child: Text(
                title,
                key: const ValueKey('appbar-title'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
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
/// meaning, a polished Present (V1) / Past (V2) / Past Participle
/// (V3) / V+ing forms panel, and 5 example sentences using all forms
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
    final textTheme = Theme.of(context).textTheme;
    final forms = verbFormsByWord[card.word];
    final examples = verbExamplesByWord[card.word] ?? const <VerbExample>[];
    final formCells = <(String, String, String)>[
      ('V1', 'form_present'.tr, forms?.v1 ?? card.word),
      ('V2', 'form_past'.tr, forms?.v2 ?? ''),
      ('V3', 'form_past_participle'.tr, forms?.v3 ?? ''),
      ('V+ing', 'form_ing'.tr, forms?.vIng ?? ''),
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
                style: textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.2,
                ),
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
        const SizedBox(height: 6),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              card.meaning,
              textAlign: TextAlign.center,
              style: textTheme.titleLarge?.copyWith(
                color: scheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // ---- Verb forms panel ----
        Container(
          key: const ValueKey('verb-forms-panel'),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                scheme.primaryContainer.withValues(alpha: 0.55),
                scheme.surfaceContainerHighest,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.25)),
            boxShadow: [
              BoxShadow(
                color: scheme.shadow.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.table_chart_outlined,
                    size: 18,
                    color: scheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'verb_forms'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < formCells.length; i++) ...[
                      if (i > 0)
                        VerticalDivider(
                          width: 1,
                          thickness: 1,
                          color: scheme.outlineVariant.withValues(alpha: 0.7),
                        ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primary,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  formCells[i].$1,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: scheme.onPrimary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Fixed label height keeps every value on
                              // one straight baseline, even when
                              // "Past Participle (V3)" wraps to 2 lines.
                              SizedBox(
                                height: 30,
                                child: Text(
                                  formCells[i].$2,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  style: textTheme.labelSmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                    height: 1.15,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  formCells[i].$3,
                                  maxLines: 1,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Icon(Icons.menu_book_outlined, size: 20, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'examples_5'.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        VerbExamplesList(examples: examples, onSpeak: onSpeak),
      ],
    );
  }
}

/// The 5 example sentences as polished cards: number badge, English
/// sentence, Bangla translation below, speaker button on the right.
class VerbExamplesList extends StatelessWidget {
  final List<VerbExample> examples;
  final void Function(String text) onSpeak;
  const VerbExamplesList({
    super.key,
    required this.examples,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        for (var i = 0; i < examples.length; i++) ...[
          Container(
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: scheme.outlineVariant),
            ),
            padding: const EdgeInsets.fromLTRB(12, 12, 4, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${i + 1}',
                    style: textTheme.labelMedium?.copyWith(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        examples[i].english,
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        examples[i].bangla,
                        style: textTheme.bodyLarge?.copyWith(
                          color: scheme.primary,
                          height: 1.35,
                        ),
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
          ),
          if (i < examples.length - 1) const SizedBox(height: 10),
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

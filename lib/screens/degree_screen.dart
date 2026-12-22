import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/degree_forms.dart';
import '../data/words.dart';
import '../widgets/common.dart';
import 'study_screen.dart';

/// Positive / Comparative / Superlative degree for every built-in
/// adjective, searchable, with the current adjective highlighted.
/// Tapping a row expands its 5 example sentences (comparative and
/// superlative included) with Bangla translations; the play button
/// opens its card.
class DegreeScreen extends StatefulWidget {
  final String? currentWord;
  const DegreeScreen({super.key, this.currentWord});

  @override
  State<DegreeScreen> createState() => _DegreeScreenState();
}

class _DegreeScreenState extends State<DegreeScreen> {
  String _query = '';
  String? _expandedWord;

  @override
  void initState() {
    super.initState();
    _expandedWord = widget.currentWord;
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    final q = _query.trim().toLowerCase();
    final rows = degreeFormsList.where((f) {
      if (q.isEmpty) return true;
      return f.positive.contains(q) ||
          f.comparative.contains(q) ||
          f.superlative.contains(q) ||
          f.meaning.contains(_query.trim());
    }).toList();
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppAppBar(title: 'degree'.tr),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SearchBar(
              hintText: 'search_hint'.tr,
              leading: const Icon(Icons.search),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                for (final (flex, h) in [
                  (2, 'Positive'),
                  (3, 'Comparative'),
                  (3, 'Superlative'),
                ])
                  Expanded(
                    flex: flex,
                    child: Text(
                      h,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const SizedBox(width: 96),
              ],
            ),
          ),
          Expanded(
            child: rows.isEmpty
                ? Center(child: Text('no_results'.tr))
                : ListView.separated(
                    itemCount: rows.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final f = rows[i];
                      final current = f.positive == widget.currentWord;
                      final expanded = f.positive == _expandedWord;
                      final examples =
                          degreeExamplesByWord[f.positive] ?? const [];
                      return Container(
                        color: current ? scheme.primaryContainer : null,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () => setState(
                                () => _expandedWord = expanded
                                    ? null
                                    : f.positive,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        for (final (flex, form) in [
                                          (2, f.positive),
                                          (3, f.comparative),
                                          (3, f.superlative),
                                        ])
                                          Expanded(
                                            flex: flex,
                                            child: Text(
                                              form,
                                              style: TextStyle(
                                                fontWeight: current
                                                    ? FontWeight.bold
                                                    : FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.volume_up_outlined,
                                          ),
                                          tooltip: 'listen'.tr,
                                          onPressed: () => c.speak(
                                            '${f.positive}, ${f.comparative}, ${f.superlative}',
                                          ),
                                        ),
                                        Icon(
                                          expanded
                                              ? Icons.expand_less
                                              : Icons.expand_more,
                                        ),
                                      ],
                                    ),
                                    Text(
                                      f.meaning,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: scheme.primary),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (expanded)
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  4,
                                  16,
                                  12,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'examples_5'.tr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 8),
                                    VerbExamplesList(
                                      examples: examples,
                                      onSpeak: c.speak,
                                    ),
                                    const SizedBox(height: 12),
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        final matches = builtInWords.where(
                                          (w) =>
                                              w.word == f.positive &&
                                              w.categoryId == 'adjective',
                                        );
                                        if (matches.isNotEmpty) {
                                          Get.to(
                                            () => StudyScreen(
                                              title: f.positive,
                                              cards: [matches.first],
                                            ),
                                          );
                                        }
                                      },
                                      icon: const Icon(Icons.play_arrow),
                                      label: Text('study'.tr),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

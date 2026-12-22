import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/verb_examples.dart';
import '../data/verb_forms.dart';
import '../data/words.dart';
import '../widgets/common.dart';
import 'study_screen.dart';

/// Present (V1) / Past (V2) / Past Participle (V3) / V+ing for every
/// built-in verb, searchable, with the current verb highlighted.
/// Tapping a verb expands its 5 example sentences (all forms, same
/// object) with Bangla translations; the play button opens its card.
class VerbFormsScreen extends StatefulWidget {
  final String? currentWord;
  const VerbFormsScreen({super.key, this.currentWord});

  @override
  State<VerbFormsScreen> createState() => _VerbFormsScreenState();
}

class _VerbFormsScreenState extends State<VerbFormsScreen> {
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
    final rows = verbFormsList.where((f) {
      if (q.isEmpty) return true;
      return f.v1.contains(q) ||
          f.v2.contains(q) ||
          f.v3.contains(q) ||
          f.vIng.contains(q) ||
          f.meaning.contains(_query.trim());
    }).toList();
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppAppBar(title: 'verb_forms'.tr),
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
                for (final h in ['V1', 'V2', 'V3', 'V+ing'])
                  Expanded(
                    child: Text(
                      h,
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
                      final current = f.v1 == widget.currentWord;
                      final expanded = f.v1 == _expandedWord;
                      final examples =
                          verbExamplesByWord[f.v1] ?? const <VerbExample>[];
                      return Container(
                        color: current ? scheme.primaryContainer : null,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () => setState(
                                () => _expandedWord = expanded ? null : f.v1,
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
                                        for (final form in [
                                          f.v1,
                                          f.v2,
                                          f.v3,
                                          f.vIng,
                                        ])
                                          Expanded(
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
                                            '${f.v1}, ${f.v2}, ${f.v3}, ${f.vIng}',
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
                                    const SizedBox(height: 6),
                                    for (
                                      var j = 0;
                                      j < examples.length;
                                      j++
                                    ) ...[
                                      Text(
                                        '${j + 1}. ${examples[j].english}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyLarge,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 18,
                                        ),
                                        child: Text(
                                          examples[j].bangla,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(color: scheme.primary),
                                        ),
                                      ),
                                      if (j < examples.length - 1)
                                        const SizedBox(height: 8),
                                    ],
                                    const SizedBox(height: 8),
                                    OutlinedButton.icon(
                                      onPressed: () {
                                        final matches = builtInWords.where(
                                          (w) =>
                                              w.word == f.v1 &&
                                              w.categoryId == 'verb',
                                        );
                                        if (matches.isNotEmpty) {
                                          Get.to(
                                            () => StudyScreen(
                                              title: f.v1,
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

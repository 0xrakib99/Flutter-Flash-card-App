import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/verb_forms.dart';
import '../data/words.dart';
import '../widgets/common.dart';
import 'study_screen.dart';

/// V1 / V2 / V3 / V+ing table for every built-in verb, searchable,
/// with the current verb highlighted and TTS for each row.
class VerbFormsScreen extends StatefulWidget {
  final String? currentWord;
  const VerbFormsScreen({super.key, this.currentWord});

  @override
  State<VerbFormsScreen> createState() => _VerbFormsScreenState();
}

class _VerbFormsScreenState extends State<VerbFormsScreen> {
  String _query = '';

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
                const SizedBox(width: 48),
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
                      return InkWell(
                        onTap: () {
                          final matches = builtInWords.where(
                            (w) => w.word == f.v1 && w.categoryId == 'verb',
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
                        child: Container(
                          color: current ? scheme.primaryContainer : null,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  for (final form in [f.v1, f.v2, f.v3, f.vIng])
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
                                    icon: const Icon(Icons.volume_up_outlined),
                                    tooltip: 'listen'.tr,
                                    onPressed: () => c.speak(
                                      '${f.v1}, ${f.v2}, ${f.v3}, ${f.vIng}',
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                f.meaning,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: scheme.primary),
                              ),
                            ],
                          ),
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

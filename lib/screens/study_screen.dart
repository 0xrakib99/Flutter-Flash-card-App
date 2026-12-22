import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/verb_examples.dart';
import '../data/verb_forms.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'verb_forms_screen.dart';

class StudyScreen extends StatefulWidget {
  final String title;
  final List<WordCard> cards;
  final int startIndex;
  final bool shuffleOnOpen;
  const StudyScreen({
    super.key,
    required this.title,
    required this.cards,
    this.startIndex = 0,
    this.shuffleOnOpen = false,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late List<WordCard> _cards;
  int _index = 0;
  bool _flipped = false;
  int _knownCount = 0;
  int _unknownCount = 0;
  bool _done = false;

  // Cached in initState so dispose never depends on GetX registration.
  late final AppController c;
  WordCard get card => _cards[_index];

  bool _isVerbCard(WordCard w) =>
      verbFormsByWord.containsKey(w.word) &&
      (verbExamplesByWord[w.word]?.length ?? 0) == 5;

  @override
  void initState() {
    super.initState();
    c = Get.find<AppController>();
    _cards = [...widget.cards];
    if (widget.shuffleOnOpen) _cards.shuffle(Random());
    _index = widget.startIndex.clamp(0, _cards.isEmpty ? 0 : _cards.length - 1);
  }

  @override
  void dispose() {
    c.tts.stop();
    super.dispose();
  }

  void _answer(bool knows) {
    c.markStudied(card.id, knows);
    setState(() {
      if (knows) {
        _knownCount++;
      } else {
        _unknownCount++;
      }
      _flipped = false;
      if (_index + 1 >= _cards.length) {
        _done = true;
      } else {
        _index++;
      }
    });
  }

  void _restart({bool shuffle = false}) {
    setState(() {
      if (shuffle) _cards.shuffle(Random());
      _index = 0;
      _flipped = false;
      _knownCount = 0;
      _unknownCount = 0;
      _done = false;
    });
  }

  void _go(int delta) {
    final next = _index + delta;
    if (next < 0 || next >= _cards.length) return;
    setState(() {
      _index = next;
      _flipped = false;
    });
  }

  void _onSwipe(DragEndDetails details) {
    final v = details.primaryVelocity ?? 0;
    if (v < -250) {
      _go(1); // swipe left -> next card
    } else if (v > 250) {
      _go(-1); // swipe right -> previous card
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_cards.isEmpty) {
      return Scaffold(
        appBar: AppAppBar(title: widget.title),
        body: Center(child: Text('no_results'.tr)),
      );
    }
    return Scaffold(
      appBar: AppAppBar(
        title: widget.title,
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: 'shuffle'.tr,
            onPressed: () => _restart(shuffle: true),
          ),
          // Verb forms icon at the end of the AppBar: tap shows the
          // present / past / past participle / ing forms and the
          // 5 sentences for every verb.
          if (verbFormsByWord.containsKey(card.word))
            IconButton(
              key: const ValueKey('verb-forms-appbar-icon'),
              icon: const Icon(Icons.table_chart_outlined),
              tooltip: 'verb_forms'.tr,
              onPressed: () =>
                  Get.to(() => VerbFormsScreen(currentWord: card.word)),
            ),
        ],
      ),
      body: _done ? _buildDone(context) : _buildCard(context),
    );
  }

  Widget _buildDone(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events_outlined,
              size: 64,
              color: Colors.amber,
            ),
            const SizedBox(height: 16),
            Text(
              'session_done'.tr,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'session_summary'.trParams({
                'known': '$_knownCount',
                'unknown': '$_unknownCount',
              }),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _restart(shuffle: true),
              icon: const Icon(Icons.replay),
              label: Text('study_again'.tr),
            ),
            const SizedBox(height: 8),
            TextButton(onPressed: () => Get.back(), child: Text('back'.tr)),
          ],
        ),
      ),
    );
  }

  /// Verb card flips like the other parts-of-speech cards: the
  /// front shows only the base/present form with a speaker button
  /// and a tap hint; tapping flips to the back (Bangla meaning
  /// big, "verb" pill, verb forms panel, then the 5 sentences as
  /// numbered cards), which scrolls so every sentence is
  /// reachable. Tapping the back flips to the front again, and
  /// the outer swipe still moves to the next/previous card.
  Widget _buildVerbCard(BuildContext context, ColorScheme scheme) {
    return GestureDetector(
      onTap: () => setState(() => _flipped = !_flipped),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, anim) {
          final turn = Tween(begin: 0.5, end: 0.0).animate(anim);
          return AnimatedBuilder(
            animation: turn,
            builder: (context, _) => Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(turn.value * 3.14159),
              child: child,
            ),
          );
        },
        child: Card(
          key: ValueKey('verb-${card.id}-$_flipped'),
          elevation: 3,
          color: _flipped
              ? scheme.primaryContainer
              : scheme.surfaceContainerHighest,
          child: SizedBox.expand(
            child: _flipped
                ? SingleChildScrollView(
                    key: const ValueKey('verb-card-back'),
                    padding: const EdgeInsets.all(20),
                    child: VerbCardDetails(card: card, onSpeak: c.speak),
                  )
                : Padding(
                    key: const ValueKey('verb-card-front'),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          card.word,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        IconButton.filledTonal(
                          key: const ValueKey('verb-card-front-speaker'),
                          icon: const Icon(Icons.volume_up),
                          tooltip: 'listen'.tr,
                          onPressed: () => c.speak(card.word),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'tap_to_flip'.tr,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: (_index + 1) / _cards.length,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 12),
              Text('${_index + 1} / ${_cards.length}'),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GestureDetector(
              key: const ValueKey('study-swipe-area'),
              behavior: HitTestBehavior.opaque,
              onHorizontalDragEnd: _onSwipe,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder: (child, anim) {
                  final flip = Tween(begin: 0.9, end: 0.0).animate(anim);
                  return AnimatedBuilder(
                    animation: flip,
                    builder: (context, _) => Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(flip.value),
                      child: FadeTransition(opacity: anim, child: child),
                    ),
                  );
                },
                child: KeyedSubtree(
                  key: ValueKey('study-card-${card.id}'),
                  child: _isVerbCard(card)
                      ? _buildVerbCard(context, scheme)
                      : GestureDetector(
                          onTap: () => setState(() => _flipped = !_flipped),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, anim) {
                              final turn = Tween(
                                begin: 0.5,
                                end: 0.0,
                              ).animate(anim);
                              return AnimatedBuilder(
                                animation: turn,
                                builder: (context, _) => Transform(
                                  alignment: Alignment.center,
                                  transform: Matrix4.identity()
                                    ..setEntry(3, 2, 0.001)
                                    ..rotateY(turn.value * 3.14159),
                                  child: child,
                                ),
                              );
                            },
                            child: Card(
                              key: ValueKey('${card.id}-$_flipped'),
                              elevation: 3,
                              color: _flipped
                                  ? scheme.primaryContainer
                                  : scheme.surfaceContainerHighest,
                              child: SizedBox.expand(
                                child: Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: _flipped
                                        ? [
                                            Text(
                                              card.meaning,
                                              textAlign: TextAlign.center,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.headlineMedium,
                                            ),
                                            if (card.pos.isNotEmpty) ...[
                                              const SizedBox(height: 8),
                                              Chip(label: Text(card.pos)),
                                            ],
                                            if (card.example.isNotEmpty) ...[
                                              const SizedBox(height: 16),
                                              Text(
                                                card.example,
                                                textAlign: TextAlign.center,
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.bodyLarge,
                                              ),
                                              if (card
                                                  .exampleBn
                                                  .isNotEmpty) ...[
                                                const SizedBox(height: 6),
                                                Text(
                                                  card.exampleBn,
                                                  textAlign: TextAlign.center,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge
                                                      ?.copyWith(
                                                        color: Theme.of(
                                                          context,
                                                        ).colorScheme.primary,
                                                      ),
                                                ),
                                              ],
                                              IconButton(
                                                icon: const Icon(
                                                  Icons.volume_up_outlined,
                                                ),
                                                tooltip: 'listen'.tr,
                                                onPressed: () =>
                                                    c.speak(card.example),
                                              ),
                                            ],
                                          ]
                                        : [
                                            Text(
                                              card.word,
                                              textAlign: TextAlign.center,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.displaySmall,
                                            ),
                                            const SizedBox(height: 12),
                                            IconButton.filledTonal(
                                              icon: const Icon(Icons.volume_up),
                                              tooltip: 'listen'.tr,
                                              onPressed: () =>
                                                  c.speak(card.word),
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              'tap_to_flip'.tr,
                                              style: Theme.of(
                                                context,
                                              ).textTheme.bodySmall,
                                            ),
                                          ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text('swipe_hint'.tr, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _answer(false),
                  icon: const Icon(Icons.close, color: Colors.red),
                  label: Text('dont_know'.tr),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Obx(
                () => IconButton(
                  icon: Icon(
                    c.isFavorite(card.id)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: c.isFavorite(card.id) ? Colors.red : null,
                  ),
                  onPressed: () => c.toggleFavorite(card.id),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _answer(true),
                  icon: const Icon(Icons.check),
                  label: Text('know'.tr),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

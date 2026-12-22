import 'dart:math';

import '../models.dart';

class QuizQuestion {
  final WordCard card;
  final List<String> options; // Bangla meanings, one is correct
  final int correctIndex;
  const QuizQuestion(this.card, this.options, this.correctIndex);
}

/// Builds [count] MCQ questions from [pool]. Distractors come from the same
/// pool when possible, otherwise from [fallback] (all built-in words).
List<QuizQuestion> buildQuiz(
  List<WordCard> pool,
  List<WordCard> fallback, {
  int count = 10,
  Random? random,
}) {
  final rng = random ?? Random();
  if (pool.isEmpty) return const [];
  final questions = [...pool]..shuffle(rng);
  final picked = questions.take(count).toList();
  return picked.map((card) {
    final distractors = <String>{};
    final samePool = [...pool]..shuffle(rng);
    for (final c in samePool) {
      if (distractors.length >= 3) break;
      if (c.meaning != card.meaning) distractors.add(c.meaning);
    }
    if (distractors.length < 3) {
      final fb = [...fallback]..shuffle(rng);
      for (final c in fb) {
        if (distractors.length >= 3) break;
        if (c.meaning != card.meaning) distractors.add(c.meaning);
      }
    }
    final options = [card.meaning, ...distractors]..shuffle(rng);
    return QuizQuestion(card, options, options.indexOf(card.meaning));
  }).toList();
}

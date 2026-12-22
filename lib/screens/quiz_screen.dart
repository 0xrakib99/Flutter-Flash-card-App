import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../data/words.dart';
import '../models.dart';
import '../services/quiz.dart';
import '../widgets/common.dart';

class QuizSetupScreen extends StatelessWidget {
  const QuizSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppController>();
    return Scaffold(
      appBar: AppBar(title: Text('quiz'.tr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.quiz_outlined),
              title: Text('all_categories'.tr),
              subtitle: Text('${c.totalWords} ${'words'.tr}'),
              trailing: const Icon(Icons.play_arrow),
              onTap: () => Get.to(() => QuizScreen(pool: c.all)),
            ),
          ),
          const SizedBox(height: 8),
          for (final cat in categories)
            Card(
              child: ListTile(
                leading: Icon(categoryIcon(cat.icon)),
                title: Text(categoryName(cat)),
                subtitle: Text(
                  '${c.cardsInCategory(cat.id).length} ${'words'.tr}',
                ),
                trailing: const Icon(Icons.play_arrow),
                onTap: () =>
                    Get.to(() => QuizScreen(pool: c.cardsInCategory(cat.id))),
              ),
            ),
        ],
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  final List<WordCard> pool;
  const QuizScreen({super.key, required this.pool});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<QuizQuestion> _questions;
  int _index = 0;
  int _score = 0;
  int? _picked;
  bool _finished = false;
  final List<QuizQuestion> _wrong = [];

  AppController get c => Get.find<AppController>();
  QuizQuestion get q => _questions[_index];

  @override
  void initState() {
    super.initState();
    _questions = buildQuiz(widget.pool, builtInWords, count: 10);
  }

  void _pick(int i) {
    if (_picked != null) return;
    setState(() {
      _picked = i;
      if (i == q.correctIndex) {
        _score++;
      } else {
        _wrong.add(q);
      }
    });
    c.markStudied(q.card.id, i == q.correctIndex);
  }

  void _next() {
    if (_index + 1 >= _questions.length) {
      c.recordQuiz(_score, _questions.length);
      setState(() => _finished = true);
    } else {
      setState(() {
        _index++;
        _picked = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _questions = buildQuiz(widget.pool, builtInWords, count: 10);
      _index = 0;
      _score = 0;
      _picked = null;
      _finished = false;
      _wrong.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('quiz'.tr)),
        body: Center(child: Text('no_results'.tr)),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text('quiz'.tr)),
      body: _finished ? _buildResult(context) : _buildQuestion(context),
    );
  }

  Widget _buildResult(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Icon(Icons.emoji_events_outlined, size: 64, color: Colors.amber),
        const SizedBox(height: 16),
        Text(
          'quiz_result'.tr,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          '${'your_score'.tr}: $_score / ${_questions.length}',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 24),
        if (_wrong.isNotEmpty) ...[
          Text(
            '${'wrong'.tr}:',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (final w in _wrong)
            ListTile(
              title: Text(w.card.word),
              subtitle: Text(w.card.meaning),
              trailing: IconButton(
                icon: const Icon(Icons.volume_up_outlined),
                onPressed: () => c.speak(w.card.word),
              ),
            ),
          const SizedBox(height: 16),
        ],
        FilledButton.icon(
          onPressed: _restart,
          icon: const Icon(Icons.replay),
          label: Text('play_again'.tr),
        ),
        const SizedBox(height: 8),
        TextButton(onPressed: () => Get.back(), child: Text('back'.tr)),
      ],
    );
  }

  Widget _buildQuestion(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: (_index + 1) / _questions.length,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 12),
              Text('${_index + 1} / ${_questions.length}'),
            ],
          ),
          const SizedBox(height: 32),
          Text('quiz_question'.tr, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  q.card.word,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up_outlined),
                tooltip: 'listen'.tr,
                onPressed: () => c.speak(q.card.word),
              ),
            ],
          ),
          const SizedBox(height: 32),
          for (var i = 0; i < q.options.length; i++) ...[
            _optionButton(context, i),
            const SizedBox(height: 12),
          ],
          const Spacer(),
          if (_picked != null)
            FilledButton(
              onPressed: _next,
              child: Text(
                _index + 1 >= _questions.length ? 'quiz_result'.tr : '→',
              ),
            ),
        ],
      ),
    );
  }

  Widget _optionButton(BuildContext context, int i) {
    Color? bg;
    IconData? icon;
    if (_picked != null) {
      if (i == q.correctIndex) {
        bg = Colors.green.withValues(alpha: 0.2);
        icon = Icons.check_circle;
      } else if (i == _picked) {
        bg = Colors.red.withValues(alpha: 0.2);
        icon = Icons.cancel;
      }
    }
    return OutlinedButton(
      onPressed: () => _pick(i),
      style: OutlinedButton.styleFrom(
        backgroundColor: bg,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        alignment: Alignment.centerLeft,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(q.options[i], style: const TextStyle(fontSize: 17)),
          ),
          if (icon != null) Icon(icon),
        ],
      ),
    );
  }
}

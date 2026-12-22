import 'dart:io';
import 'dart:math';

import 'package:flash_cards/controllers/app_controller.dart';
import 'package:flash_cards/data/degree_forms.dart';
import 'package:flash_cards/data/verb_examples.dart';
import 'package:flash_cards/data/verb_forms.dart';
import 'package:flash_cards/data/word_examples.dart';
import 'package:flash_cards/data/words.dart';
import 'package:flash_cards/main.dart';
import 'package:flash_cards/widgets/animated_theme.dart';
import 'package:flash_cards/models.dart';
import 'package:flash_cards/screens/degree_screen.dart';
import 'package:flash_cards/screens/study_screen.dart';
import 'package:flash_cards/screens/verb_forms_screen.dart';
import 'package:flash_cards/translations.dart';
import 'package:flash_cards/services/quiz.dart';
import 'package:flash_cards/services/store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';

void main() {
  group('built-in vocabulary', () {
    test('8 parts of speech, 50+ words each, meaning + full sentences', () {
      expect(categories.length, 8);
      expect(categories.map((c) => c.id).toList(), [
        'noun',
        'pronoun',
        'verb',
        'adjective',
        'adverb',
        'preposition',
        'conjunction',
        'interjection',
      ]);
      expect(builtInWords.length, greaterThanOrEqualTo(400));
      final ids = builtInWords.map((w) => w.id).toSet();
      expect(ids.length, builtInWords.length);
      for (final w in builtInWords) {
        expect(w.word, isNotEmpty);
        expect(w.meaning, isNotEmpty, reason: w.word);
        expect(w.pos, isNotEmpty, reason: w.word);
        expect(w.example, isNotEmpty, reason: w.word);
        // Complete English sentence + complete Bangla translation.
        expect(
          RegExp(r'[.!?]$').hasMatch(w.example.trim()),
          isTrue,
          reason: w.word,
        );
        expect(w.exampleBn, isNotEmpty, reason: w.word);
        expect(w.categoryId, w.pos, reason: w.word);
        expect(categories.map((c) => c.id), contains(w.categoryId));
      }
    });

    test('every part of speech has 50+ unique words', () {
      for (final cat in categories) {
        final inCat = builtInWords.where((w) => w.categoryId == cat.id);
        expect(inCat.length, greaterThanOrEqualTo(50), reason: cat.id);
        final words = inCat.map((w) => w.word.toLowerCase()).toSet();
        expect(words.length, inCat.length, reason: '${cat.id} unique');
      }
    });

    test('pre-existing word ids kept (favorites/progress migration)', () {
      final ids = builtInWords.map((w) => w.id).toSet();
      expect(ids, contains('daily-001'));
      expect(ids, contains('verbs-001'));
      expect(ids, contains('adjectives-001'));
    });
  });

  group('quiz builder', () {
    test('options are unique and contain the answer once', () {
      final qs = buildQuiz(
        builtInWords,
        builtInWords,
        count: 10,
        random: Random(7),
      );
      expect(qs.length, 10);
      for (final q in qs) {
        expect(q.options.length, 4);
        expect(q.options.toSet().length, 4);
        expect(q.options[q.correctIndex], q.card.meaning);
      }
    });

    test('small pool still gets 4 options from fallback', () {
      final pool = builtInWords.take(2).toList();
      final qs = buildQuiz(pool, builtInWords, count: 10, random: Random(3));
      expect(qs.length, 2);
      for (final q in qs) {
        expect(q.options.length, 4);
      }
    });
  });

  group('streak', () {
    test('counts consecutive days ending today', () {
      final now = DateTime(2026, 12, 22);
      final days = {
        dayKey(now): 5,
        dayKey(now.subtract(const Duration(days: 1))): 3,
        dayKey(now.subtract(const Duration(days: 2))): 1,
        dayKey(now.subtract(const Duration(days: 4))): 9,
      };
      expect(streakDays(days, now), 3);
    });

    test('not studying yet today keeps yesterday streak', () {
      final now = DateTime(2026, 12, 22);
      final days = {
        dayKey(now.subtract(const Duration(days: 1))): 3,
        dayKey(now.subtract(const Duration(days: 2))): 1,
      };
      expect(streakDays(days, now), 2);
      expect(streakDays({}, now), 0);
    });
  });

  group('store + backup', () {
    late Directory tmp;
    late Store store;
    late AppController c;

    setUp(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_test');
      Hive.init(tmp.path);
      store = await Store.open();
      c = AppController(store);
      c.onInit();
    });

    tearDown(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
      Get.reset();
    });

    test('fresh store is empty (no fake/demo data)', () {
      expect(c.favorites, isEmpty);
      expect(c.learnedCount, 0);
      expect(c.decks, isEmpty);
      expect(c.todayCount, 0);
      expect(c.totalWords, builtInWords.length);
    });

    test('favorite and known persist in store', () async {
      final id = builtInWords.first.id;
      await c.toggleFavorite(id);
      await c.markStudied(id, true);
      expect(store.favorites, contains(id));
      expect(store.known[id]?.known, isTrue);
      expect(c.todayCount, 1);
      expect(c.learnedCount, 1);
    });

    test('deck and card CRUD', () async {
      final deck = await c.createDeck('My Words');
      await c.addCard(deck, word: 'apple', meaning: 'আপেল');
      expect(c.decks.single.cards.length, 1);
      final card = c.decks.single.cards.single;
      await c.editCard(deck, card, word: 'apple', meaning: 'আপেল ফল');
      expect(c.decks.single.cards.single.meaning, 'আপেল ফল');
      await c.toggleFavorite(card.id);
      await c.deleteCard(deck, c.decks.single.cards.single);
      expect(c.decks.single.cards, isEmpty);
      expect(c.favorites, isNot(contains(card.id)));
      await c.renameDeck(deck, 'Renamed');
      expect(c.decks.single.name, 'Renamed');
      await c.deleteDeck(deck);
      expect(c.decks, isEmpty);
      expect(store.decks, isEmpty);
    });

    test('search finds English and Bangla', () {
      final w = builtInWords.first;
      expect(c.search(w.word).map((e) => e.id), contains(w.id));
      expect(c.search(w.meaning).map((e) => e.id), contains(w.id));
      expect(c.search('zzzznotaword'), isEmpty);
    });

    test('backup round trip merges and is idempotent', () async {
      final deck = await c.createDeck('Trip');
      await c.addCard(deck, word: 'hotel', meaning: 'হোটেল');
      await c.toggleFavorite(builtInWords[5].id);
      await c.markStudied(builtInWords[5].id, true);
      await c.recordQuiz(8, 10);
      final backup = store.exportBackup();

      // Wipe and import.
      await store.box.clear();
      c.reload();
      expect(c.decks, isEmpty);
      await store.importBackup(Store.validateBackup(backup));
      c.reload();
      expect(c.decks.single.name, 'Trip');
      expect(c.decks.single.cards.single.word, 'hotel');
      expect(c.favorites, contains(builtInWords[5].id));
      expect(c.learnedCount, 1);
      expect(c.quizHistory.single.score, 8);

      // Second import changes nothing.
      await store.importBackup(Store.validateBackup(backup));
      c.reload();
      expect(c.decks.length, 1);
      expect(c.quizHistory.length, 1);
      expect(c.favorites.length, 1);
    });

    test('corrupt and newer backups are rejected before mutating', () {
      expect(
        () => Store.validateBackup({'app': 'other'}),
        throwsFormatException,
      );
      expect(() => Store.validateBackup('junk'), throwsFormatException);
      expect(
        () => Store.validateBackup({'app': 'flashcards-bd', 'version': 99}),
        throwsFormatException,
      );
    });
  });

  testWidgets('app shell shows 5 tabs and settings gear', (tester) async {
    late Directory tmp;
    late AppController controller;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_widget');
      Hive.init(tmp.path);
      final store = await Store.open();
      controller = Get.put(AppController(store));
    });
    await tester.pumpWidget(FlashCardsApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
    // AppBar shows only the centered title text, no app icon/logo.
    expect(find.byKey(const ValueKey('appbar-logo')), findsNothing);
    final appBarTitle = find.byKey(const ValueKey('appbar-title'));
    expect(appBarTitle, findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Flashcard'),
      ),
      findsOneWidget,
    );
    expect(tester.getTopLeft(appBarTitle).dx, lessThan(40));
    expect(find.text('হোম'), findsWidgets);
    // Home shows real total word count.
    expect(find.text('${builtInWords.length}'), findsWidgets);

    // Visit every tab without exceptions.
    for (final icon in [
      Icons.style_outlined,
      Icons.favorite_border,
      Icons.bar_chart_outlined,
      Icons.person_outline,
      Icons.home_outlined,
    ]) {
      await tester.tap(find.byIcon(icon).last);
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
    }

    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });

  test('15 animated themes plus none', () {
    expect(animatedThemeIds.length, 16);
    expect(animatedThemeIds.toSet().length, 16);
    expect(
      animatedThemeIds,
      containsAll([
        'letters',
        'birds',
        'flowers',
        'stars',
        'rain',
        'snow',
        'bubbles',
        'leaves',
        'hearts',
        'waves',
        'clouds',
        'butterflies',
        'sparkles',
        'geometric',
        'aurora',
      ]),
    );
  });

  group('verb forms', () {
    test('every built-in verb has complete V1 V2 V3 V+ing forms', () {
      final verbs = builtInWords.where((w) => w.categoryId == 'verb').toList();
      expect(verbs.length, 150);
      expect(verbFormsList.length, verbs.length);
      for (final v in verbs) {
        final f = verbFormsByWord[v.word];
        expect(f, isNotNull, reason: v.word);
        expect(f!.v1, v.word);
        expect(f.v2, isNotEmpty, reason: v.word);
        expect(f.v3, isNotEmpty, reason: v.word);
        expect(f.vIng, endsWith('ing'), reason: v.word);
        expect(f.meaning, v.meaning);
      }
    });

    test('irregular verb forms are correct', () {
      void check(String v1, String v2, String v3, String ving) {
        final f = verbFormsByWord[v1]!;
        expect([f.v2, f.v3, f.vIng], [v2, v3, ving], reason: v1);
      }

      check('run', 'ran', 'run', 'running');
      check('write', 'wrote', 'written', 'writing');
      check('eat', 'ate', 'eaten', 'eating');
      check('drink', 'drank', 'drunk', 'drinking');
      check('teach', 'taught', 'taught', 'teaching');
      check('begin', 'began', 'begun', 'beginning');
      check('choose', 'chose', 'chosen', 'choosing');
      check('give', 'gave', 'given', 'giving');
      check('take', 'took', 'taken', 'taking');
      check('forget', 'forgot', 'forgotten', 'forgetting');
      check('read', 'read', 'read', 'reading');
      check('study', 'studied', 'studied', 'studying');
      check('carry', 'carried', 'carried', 'carrying');
    });

    test('shuffle keeps the same verb set in a different order', () {
      final verbs = builtInWords.where((w) => w.categoryId == 'verb').toList();
      final shuffled = [...verbs]..shuffle(Random(7));
      expect(shuffled.map((w) => w.id).toSet(), verbs.map((w) => w.id).toSet());
      expect(
        shuffled.map((w) => w.id).toList(),
        isNot(verbs.map((w) => w.id).toList()),
      );
    });
  });

  test('deck json round trip', () {
    final deck = Deck(
      id: 'd1',
      name: 'Test',
      updatedAt: 42,
      cards: [
        const WordCard(
          id: 'c1',
          word: 'book',
          meaning: 'বই',
          pos: 'noun',
          example: 'Read a book.',
          categoryId: 'custom',
          isCustom: true,
          deckId: 'd1',
        ),
      ],
    );
    final back = Deck.fromJson(deck.toJson());
    expect(back.name, 'Test');
    expect(back.cards.single.meaning, 'বই');
    expect(back.cards.single.isCustom, isTrue);
  });

  group('verb card content', () {
    test('every verb has exactly 5 sentences using all forms', () {
      final verbs = builtInWords.where((w) => w.categoryId == 'verb').toList();
      expect(verbs.length, 150);
      expect(verbExamplesByWord.length, 150);
      for (final v in verbs) {
        final examples = verbExamplesByWord[v.word];
        expect(examples, isNotNull, reason: v.word);
        expect(examples!.length, 5, reason: v.word);
        for (final e in examples) {
          expect(e.english.trim(), endsWith('.'), reason: v.word);
          expect(
            e.english.split(' ').length,
            greaterThanOrEqualTo(3),
            reason: '${v.word}: ${e.english}',
          );
          expect(e.bangla.trim(), endsWith('।'), reason: v.word);
          expect(e.bangla.length, greaterThan(5), reason: v.word);
        }
        // Distinct sentences, except read (V1 and V2 share spelling).
        expect(
          examples.map((e) => e.english).toSet().length,
          verbFormsByWord[v.word]!.v1 == verbFormsByWord[v.word]!.v2 ? 4 : 5,
          reason: v.word,
        );
        final f = verbFormsByWord[v.word]!;
        expect(
          [f.v1, f.v2, f.v3, f.vIng].every((x) => x.isNotEmpty),
          isTrue,
          reason: v.word,
        );
        // All forms used: present V1, past V2, have/has + V3,
        // am/is + V+ing, will + V1.
        final en = examples.map((e) => e.english).toList();
        if (v.word == 'happen') {
          expect(en[0], contains('happens'), reason: en[0]);
        } else {
          expect(en[0].split(' '), contains(f.v1), reason: en[0]);
        }
        expect(en[1].split(' '), contains(f.v2), reason: en[1]);
        if (v.word == 'happen') {
          expect(en[2], contains('has happened'), reason: en[2]);
          expect(en[3], contains('is happening'));
        } else {
          expect(en[2], contains('have ${f.v3}'), reason: en[2]);
          expect(en[3], contains('am ${f.vIng}'), reason: en[3]);
        }
        expect(en[4], contains('will ${f.v1}'), reason: en[4]);
      }
    });

    test('eat card has meaning, forms and its 5 sentences', () {
      final eat = builtInWords.firstWhere((w) => w.word == 'eat');
      expect(eat.meaning, 'খাওয়া');
      final f = verbFormsByWord['eat']!;
      expect([f.v1, f.v2, f.v3, f.vIng], ['eat', 'ate', 'eaten', 'eating']);
      expect(verbExamplesByWord['eat']!.map((e) => e.english).toList(), [
        'I eat rice.',
        'I ate rice.',
        'I have eaten rice.',
        'I am eating rice.',
        'I will eat rice.',
      ]);
      expect(verbExamplesByWord['eat']!.map((e) => e.bangla).toList(), [
        'আমি ভাত খাই।',
        'আমি ভাত খেয়েছিলাম।',
        'আমি ভাত খেয়েছি।',
        'আমি ভাত খাচ্ছি।',
        'আমি ভাত খাব।',
      ]);
    });
  });

  group('5 sentences every part of speech', () {
    test('every built-in word has exactly 5 sentences with Bangla', () {
      expect(builtInWords.length, 837);
      final counts = <String, int>{};
      for (final w in builtInWords) {
        counts[w.categoryId] = (counts[w.categoryId] ?? 0) + 1;
        final examples = examplesForWord(w);
        expect(examples.length, 5, reason: '${w.categoryId} ${w.word}');
        // Verbs like read (V1 == V2) repeat the present sentence
        // in the past slot by design; everything else is unique.
        final verbForms = verbFormsByWord[w.word];
        final expectedUnique =
            w.categoryId == 'verb' &&
                verbForms != null &&
                verbForms.v1 == verbForms.v2
            ? 4
            : 5;
        expect(
          examples.map((e) => e.english).toSet().length,
          expectedUnique,
          reason: '${w.categoryId} ${w.word} duplicate sentence',
        );
        for (final e in examples) {
          expect(e.english.trim().length, greaterThan(3), reason: w.word);
          expect(e.bangla.trim().length, greaterThan(3), reason: w.word);
          expect(
            RegExp(r'[\u0980-\u09FF]').hasMatch(e.bangla),
            isTrue,
            reason: '${w.word}: ${e.bangla}',
          );
        }
        if (w.categoryId != 'verb') {
          expect(examples.first.english, w.example, reason: w.word);
          expect(extraExamplesById[w.id]?.length, 4, reason: w.word);
        }
      }
      expect(counts, {
        'noun': 318,
        'pronoun': 59,
        'verb': 150,
        'adjective': 84,
        'adverb': 60,
        'preposition': 56,
        'conjunction': 55,
        'interjection': 55,
      });
      expect(extraExamplesById.length, 687);
    });
  });

  testWidgets(
    'noun card flips like verb: word front, meaning + pill + 5 sentences',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      late Directory tmp;
      await tester.runAsync(() async {
        tmp = await Directory.systemTemp.createTemp('flashcards_noun');
        Hive.init(tmp.path);
        final store = await Store.open();
        Get.put(AppController(store));
      });
      final morning = builtInWords.firstWhere((w) => w.word == 'morning');
      await tester.pumpWidget(
        GetMaterialApp(
          translations: AppTranslations(),
          locale: const Locale('bn'),
          home: StudyScreen(title: 'বিশেষ্য (Noun)', cards: [morning]),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('word-card-front')), findsOneWidget);
      expect(find.text('morning'), findsOneWidget);
      expect(find.text('সকাল'), findsNothing);
      await tester.tap(find.text('morning'));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('word-card-back')), findsOneWidget);
      expect(find.text('সকাল'), findsOneWidget);
      expect(find.byKey(const ValueKey('word-card-pos-pill')), findsOneWidget);
      expect(find.text('noun'), findsOneWidget);
      expect(find.byKey(const ValueKey('verb-forms-panel')), findsNothing);
      for (final e in examplesForWord(morning)) {
        await tester.ensureVisible(find.text(e.english));
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text(e.english), findsWidgets, reason: e.english);
        expect(find.text(e.bangla), findsWidgets, reason: e.bangla);
      }
      expect(tester.takeException(), isNull);
      await tester.runAsync(() async {
        await Hive.close();
        await tmp.delete(recursive: true);
      });
      Get.reset();
    },
  );

  testWidgets(
    'verb card front is base form, tap flips to meaning + 5 sentences',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      late Directory tmp;
      await tester.runAsync(() async {
        tmp = await Directory.systemTemp.createTemp('flashcards_verb');
        Hive.init(tmp.path);
        final store = await Store.open();
        Get.put(AppController(store));
      });
      final eat = builtInWords.firstWhere((w) => w.word == 'eat');
      await tester.pumpWidget(
        GetMaterialApp(
          translations: AppTranslations(),
          locale: const Locale('bn'),
          home: StudyScreen(title: 'ক্রিয়া (Verb)', cards: [eat]),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      // Front: base/present form big, speaker button, tap hint only.
      expect(find.byKey(const ValueKey('word-card-front')), findsOneWidget);
      expect(find.text('eat'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('word-card-front-speaker')),
        findsOneWidget,
      );
      expect(find.text('উল্টাতে কার্ডে চাপ দিন'), findsOneWidget);
      expect(find.text('খাওয়া'), findsNothing);
      expect(find.byKey(const ValueKey('verb-forms-panel')), findsNothing);
      expect(find.text('I eat rice.'), findsNothing);
      // Tap flips to the back: meaning big, verb pill, forms panel,
      // then the 5 numbered sentences with Bangla translations.
      await tester.tap(find.text('eat'));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(find.byKey(const ValueKey('word-card-back')), findsOneWidget);
      expect(find.byKey(const ValueKey('word-card-meaning')), findsOneWidget);
      expect(find.text('খাওয়া'), findsOneWidget);
      expect(find.byKey(const ValueKey('word-card-pos-pill')), findsOneWidget);
      expect(find.text('verb'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('word-card-back-speaker')),
        findsOneWidget,
      );
      for (final text in [
        'Present',
        'Past',
        'Past Participle',
        'V+ing',
        'ate',
        'eaten',
        'eating',
        'I eat rice.',
        'আমি ভাত খাই।',
        'I ate rice.',
        'আমি ভাত খেয়েছিলাম।',
        'I have eaten rice.',
        'আমি ভাত খেয়েছি।',
        'I am eating rice.',
        'আমি ভাত খাচ্ছি।',
        'I will eat rice.',
        'আমি ভাত খাব।',
      ]) {
        expect(find.text(text), findsWidgets, reason: text);
      }
      // No duplicate form text: badge + plain label only, no panel header.
      expect(find.byKey(const ValueKey('verb-forms-panel')), findsOneWidget);
      expect(find.text('Verb Forms'), findsNothing);
      expect(find.text('V1'), findsOneWidget);
      expect(find.text('Ing Form'), findsOneWidget);
      for (final dup in [
        'Verb Forms (V1 V2 V3 V+ing)',
        'Present (V1)',
        'Past (V2)',
        'Past Participle (V3)',
      ]) {
        expect(find.text(dup), findsNothing, reason: dup);
      }
      expect(find.byKey(const ValueKey('appbar-logo')), findsNothing);
      final appBarTitle = find.byKey(const ValueKey('appbar-title'));
      expect(appBarTitle, findsOneWidget);
      expect(tester.getCenter(appBarTitle).dx, closeTo(160, 1));
      // Back scrolls: the 5th sentence is reachable on a small screen.
      await tester.ensureVisible(find.text('I will eat rice.'));
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(
        tester.getRect(find.text('আমি ভাত খাব।')).bottom,
        lessThanOrEqualTo(568),
      );
      // Tapping the back flips to the front again.
      await tester.tap(find.text('I will eat rice.'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('word-card-front')), findsOneWidget);
      expect(find.text('eat'), findsOneWidget);
      expect(find.text('খাওয়া'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.runAsync(() async {
        await Hive.close();
        await tmp.delete(recursive: true);
      });
      Get.reset();
    },
  );

  testWidgets('verb card swipe left next, swipe right previous', (
    tester,
  ) async {
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_verb_swipe');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    final verbs = [
      builtInWords.firstWhere((w) => w.word == 'eat'),
      builtInWords.firstWhere((w) => w.word == 'drink'),
    ];
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: StudyScreen(title: 'ক্রিয়া (Verb)', cards: verbs),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('eat'), findsOneWidget);
    await tester.fling(
      find.byKey(const ValueKey('study-swipe-area')),
      const Offset(-400, 0),
      1200,
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('drink'), findsOneWidget);
    // Flip to the back, then swipe right: previous card, front side.
    await tester.tap(find.text('drink'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('পান করা'), findsOneWidget);
    await tester.fling(
      find.byKey(const ValueKey('study-swipe-area')),
      const Offset(400, 0),
      1200,
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('eat'), findsOneWidget);
    expect(find.byKey(const ValueKey('word-card-front')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });

  testWidgets('AppBar verb icon at end opens forms + 5 sentences', (
    tester,
  ) async {
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_verb_icon');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    final eat = builtInWords.firstWhere((w) => w.word == 'eat');
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: StudyScreen(title: 'ক্রিয়া (Verb)', cards: [eat]),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    final icon = find.byKey(const ValueKey('verb-forms-appbar-icon'));
    expect(icon, findsOneWidget);
    // Icon sits at the end (right side) of the AppBar.
    expect(
      tester.getCenter(icon).dx,
      greaterThan(tester.getSize(find.byType(Scaffold).first).width / 2),
    );
    await tester.tap(icon);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(VerbFormsScreen), findsOneWidget);
    // Current verb is expanded; search brings it on screen with
    // its forms and all 5 sentences.
    await tester.enterText(find.byType(SearchBar), 'eat');
    await tester.pump(const Duration(milliseconds: 500));
    for (final text in [
      'I eat rice.',
      'আমি ভাত খাই।',
      'I ate rice.',
      'I have eaten rice.',
      'I am eating rice.',
      'I will eat rice.',
      'আমি ভাত খাব।',
    ]) {
      expect(find.text(text), findsWidgets, reason: text);
    }
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });

  testWidgets('non-verb card still flips to meaning + sentence', (
    tester,
  ) async {
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_noun');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    final noun = builtInWords.firstWhere((w) => w.categoryId == 'noun');
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: StudyScreen(title: noun.word, cards: [noun]),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(noun.word), findsWidgets);
    await tester.tap(find.text(noun.word).first);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(noun.meaning), findsWidgets);
    expect(find.text(noun.example), findsWidgets);
    expect(find.text(noun.exampleBn), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });
  testWidgets('swipe left next card, swipe right previous card', (
    tester,
  ) async {
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_swipe');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    final nouns = builtInWords
        .where((w) => w.categoryId == 'noun')
        .take(3)
        .toList();
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: StudyScreen(title: 'Cards', cards: nouns),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(nouns[0].word), findsWidgets);
    await tester.fling(
      find.byKey(const ValueKey('study-swipe-area')),
      const Offset(-400, 0),
      1200,
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(nouns[1].word), findsWidgets);
    await tester.fling(
      find.byKey(const ValueKey('study-swipe-area')),
      const Offset(400, 0),
      1200,
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(nouns[0].word), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });

  group('adjective degree', () {
    test('degree complete for all 84 adjectives with 5 sentences', () {
      final adjectives = builtInWords
          .where((w) => w.categoryId == 'adjective')
          .toList();
      expect(adjectives.length, 84);
      expect(degreeFormsList.length, 84);
      expect(degreeExamplesByWord.length, 84);
      for (final w in adjectives) {
        final f = degreeFormsByWord[w.word];
        expect(f, isNotNull, reason: w.word);
        expect(f!.positive, w.word);
        expect(f.comparative, isNotEmpty, reason: w.word);
        expect(f.superlative, isNotEmpty, reason: w.word);
        expect(f.meaning, w.meaning, reason: w.word);
        final examples = examplesForWord(w);
        expect(examples.length, 5, reason: w.word);
        expect(examples, degreeExamplesByWord[w.word], reason: w.word);
        // Comparative and superlative are used in sentences.
        expect(
          examples.any((e) => e.english.contains(f.comparative)),
          isTrue,
          reason: '${w.word} comparative sentence',
        );
        expect(
          examples.any((e) => e.english.contains(f.superlative)),
          isTrue,
          reason: '${w.word} superlative sentence',
        );
        for (final e in examples) {
          expect(
            RegExp(r'[\u0980-\u09FF]').hasMatch(e.bangla),
            isTrue,
            reason: '${w.word}: ${e.bangla}',
          );
        }
      }
    });

    test('degree spot checks: doubling, -y, long and irregular-style', () {
      expect(degreeFormsByWord['big']!.comparative, 'bigger');
      expect(degreeFormsByWord['big']!.superlative, 'biggest');
      expect(degreeFormsByWord['hot']!.comparative, 'hotter');
      expect(degreeFormsByWord['sad']!.superlative, 'saddest');
      expect(degreeFormsByWord['happy']!.comparative, 'happier');
      expect(degreeFormsByWord['easy']!.superlative, 'easiest');
      expect(degreeFormsByWord['beautiful']!.comparative, 'more beautiful');
      expect(degreeFormsByWord['beautiful']!.superlative, 'most beautiful');
      expect(degreeFormsByWord['delicious']!.comparative, 'more delicious');
      expect(degreeFormsByWord['good'], isNull); // not a built-in adjective
    });
  });

  testWidgets('adjective card back shows degree panel + degree sentences', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_degree_card');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    final big = builtInWords.firstWhere((w) => w.word == 'big');
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: StudyScreen(title: 'বিশেষণ (Adjective)', cards: [big]),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey('degree-panel')), findsNothing);
    await tester.tap(find.text('big'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('degree-panel')), findsOneWidget);
    expect(find.byKey(const ValueKey('verb-forms-panel')), findsNothing);
    for (final text in [
      'Positive',
      'Comparative',
      'Superlative',
      'bigger',
      'biggest',
      'This one is bigger than that one.',
      'এটি ওটির চেয়ে বেশি বড়।',
      'This one is the biggest of all.',
      'এটি সবগুলোর মধ্যে সবচেয়ে বড়।',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });

  testWidgets(
    'premium Degree icon beside shuffle only on adjective, tap opens Degree',
    (tester) async {
      late Directory tmp;
      await tester.runAsync(() async {
        tmp = await Directory.systemTemp.createTemp('flashcards_degree_icon');
        Hive.init(tmp.path);
        final store = await Store.open();
        Get.put(AppController(store));
      });
      final big = builtInWords.firstWhere((w) => w.word == 'big');
      final morning = builtInWords.firstWhere((w) => w.word == 'morning');
      await tester.pumpWidget(
        GetMaterialApp(
          translations: AppTranslations(),
          locale: const Locale('bn'),
          home: StudyScreen(title: 'বিশেষণ (Adjective)', cards: [big, morning]),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      final shuffle = find.byKey(const ValueKey('study-shuffle-icon'));
      final dIcon = find.byKey(const ValueKey('degree-appbar-icon'));
      expect(shuffle, findsOneWidget);
      expect(dIcon, findsOneWidget);
      expect(find.byIcon(Icons.workspace_premium_rounded), findsOneWidget);
      expect(find.text('D'), findsNothing);
      // D sits immediately beside (right of) the shuffle icon.
      expect(
        tester.getCenter(dIcon).dx - tester.getCenter(shuffle).dx,
        inInclusiveRange(40, 56),
      );
      await tester.tap(dIcon);
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(DegreeScreen), findsOneWidget);
      await tester.enterText(find.byType(SearchBar), 'big');
      await tester.pump(const Duration(milliseconds: 500));
      for (final text in [
        'Positive',
        'Comparative',
        'Superlative',
        'bigger',
        'biggest',
        'This one is bigger than that one.',
        'This one is the biggest of all.',
      ]) {
        expect(find.text(text), findsWidgets, reason: text);
      }
      expect(tester.takeException(), isNull);
      await tester.runAsync(() async {
        await Hive.close();
        await tmp.delete(recursive: true);
      });
      Get.reset();
    },
  );

  testWidgets('no Degree icon on non-adjective study cards', (tester) async {
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_no_degree');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    final morning = builtInWords.firstWhere((w) => w.word == 'morning');
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: StudyScreen(title: 'বিশেষ্য (Noun)', cards: [morning]),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey('study-shuffle-icon')), findsOneWidget);
    expect(find.byKey(const ValueKey('degree-appbar-icon')), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });

  testWidgets('cards tab adjective context shows shuffle + Degree in AppBar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    late Directory tmp;
    await tester.runAsync(() async {
      tmp = await Directory.systemTemp.createTemp('flashcards_degree_cards');
      Hive.init(tmp.path);
      final store = await Store.open();
      Get.put(AppController(store));
    });
    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('bn'),
        home: const ShellScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('কার্ড').last);
    await tester.pump(const Duration(milliseconds: 500));
    // No adjective context yet: no shuffle/D pair in the AppBar.
    expect(find.byKey(const ValueKey('degree-appbar-icon')), findsNothing);
    final adjChip = find.textContaining('Adjective');
    for (var i = 0; i < 4 && adjChip.evaluate().isEmpty; i++) {
      await tester.drag(find.byType(ChoiceChip).first, const Offset(-300, 0));
      await tester.pump(const Duration(milliseconds: 300));
    }
    await tester.ensureVisible(adjChip);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(adjChip);
    await tester.pump(const Duration(milliseconds: 500));
    final shuffle = find.byKey(const ValueKey('cards-adjective-shuffle-icon'));
    final dIcon = find.byKey(const ValueKey('degree-appbar-icon'));
    expect(shuffle, findsOneWidget);
    expect(dIcon, findsOneWidget);
    expect(
      tester.getCenter(dIcon).dx - tester.getCenter(shuffle).dx,
      inInclusiveRange(40, 56),
    );
    await tester.tap(dIcon);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.byType(DegreeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.runAsync(() async {
      await Hive.close();
      await tmp.delete(recursive: true);
    });
    Get.reset();
  });
}

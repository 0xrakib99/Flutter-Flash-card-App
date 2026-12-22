import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/words.dart';
import '../models.dart';
import '../services/reminder.dart';
import '../services/store.dart';
import '../services/tts.dart';

class AppController extends GetxController {
  final Store store;
  AppController(this.store);

  final tabIndex = 0.obs;
  // Cards-tab context shared with the shell AppBar, so the
  // adjective shuffle + Degree premium icons appear only while the
  // adjective category is selected (and not while searching).
  final cardsCategoryId = RxnString();
  final cardsSearching = false.obs;
  final cardsShuffleSeed = DateTime.now().millisecondsSinceEpoch.obs;
  final favorites = <String>{}.obs;
  final known = <String, KnownEntry>{}.obs;
  final decks = <Deck>[].obs;
  final studyDays = <String, int>{}.obs;
  final quizHistory = <QuizResult>[].obs;
  final profileName = ''.obs;
  final dailyGoal = 20.obs;
  final language = 'bn'.obs;
  final themeModeName = 'system'.obs;
  final animatedTheme = 'none'.obs;
  final ttsRate = 0.45.obs;
  final reminderOn = false.obs;
  final reminderHour = 20.obs;
  final reminderMinute = 0.obs;

  final tts = TtsService();
  final reminder = ReminderService();

  @override
  void onInit() {
    super.onInit();
    reload();
  }

  void reload() {
    favorites.assignAll(store.favorites);
    known.assignAll(store.known);
    decks.assignAll(store.decks);
    studyDays.assignAll(store.studyDays);
    quizHistory.assignAll(store.quizHistory);
    profileName.value = store.profileName;
    dailyGoal.value = store.dailyGoal;
    language.value = store.language;
    themeModeName.value = store.themeMode;
    animatedTheme.value = store.animatedTheme;
    ttsRate.value = store.ttsRate;
    reminderOn.value = store.reminderOn;
    reminderHour.value = store.reminderHour;
    reminderMinute.value = store.reminderMinute;
  }

  List<WordCard> get all => allCards(decks);
  int get totalWords => all.length;
  int get learnedCount => known.values.where((e) => e.known).length;
  int get todayCount => studyDays[dayKey(DateTime.now())] ?? 0;
  int get streak => streakDays(studyDays, DateTime.now());

  List<WordCard> cardsInCategory(String categoryId) =>
      builtInWords.where((w) => w.categoryId == categoryId).toList();

  int learnedInCategory(String categoryId) => cardsInCategory(
    categoryId,
  ).where((w) => known[w.id]?.known ?? false).length;

  List<WordCard> get favoriteCards =>
      all.where((c) => favorites.contains(c.id)).toList();

  bool isFavorite(String id) => favorites.contains(id);
  bool isKnown(String id) => known[id]?.known ?? false;

  Future<void> toggleFavorite(String id) async {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    favorites.refresh();
    await store.saveFavorites(favorites.toSet());
  }

  /// Records a study answer: known state + today's count.
  Future<void> markStudied(String id, bool knows) async {
    known[id] = KnownEntry(knows, DateTime.now().millisecondsSinceEpoch);
    known.refresh();
    await store.saveKnown(Map.of(known));
    final key = dayKey(DateTime.now());
    studyDays[key] = (studyDays[key] ?? 0) + 1;
    studyDays.refresh();
    await store.saveStudyDays(Map.of(studyDays));
  }

  Future<void> recordQuiz(int score, int total) async {
    quizHistory.add(
      QuizResult(DateTime.now().millisecondsSinceEpoch, score, total),
    );
    await store.saveQuizHistory(quizHistory.toList());
  }

  List<WordCard> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return all
        .where(
          (c) =>
              c.word.toLowerCase().contains(q) ||
              c.meaning.contains(query.trim()),
        )
        .take(100)
        .toList();
  }

  // ---- decks CRUD ----
  String _newId(String prefix) =>
      '$prefix-${DateTime.now().microsecondsSinceEpoch}-${Random().nextInt(9999)}';

  Future<Deck> createDeck(String name) async {
    final deck = Deck(id: _newId('deck'), name: name.trim());
    decks.add(deck);
    await store.saveDecks(decks.toList());
    return deck;
  }

  Future<void> renameDeck(Deck deck, String name) async {
    deck.name = name.trim();
    deck.updatedAt = DateTime.now().millisecondsSinceEpoch;
    decks.refresh();
    await store.saveDecks(decks.toList());
  }

  Future<void> deleteDeck(Deck deck) async {
    decks.removeWhere((d) => d.id == deck.id);
    // Clean favorites/known pointing at the deck's cards.
    final ids = deck.cards.map((c) => c.id).toSet();
    favorites.removeAll(ids);
    known.removeWhere((k, _) => ids.contains(k));
    favorites.refresh();
    known.refresh();
    await store.saveDecks(decks.toList());
    await store.saveFavorites(favorites.toSet());
    await store.saveKnown(Map.of(known));
  }

  Future<void> addCard(
    Deck deck, {
    required String word,
    required String meaning,
    String pos = '',
    String example = '',
    String exampleBn = '',
  }) async {
    deck.cards.add(
      WordCard(
        id: _newId('card'),
        word: word.trim(),
        meaning: meaning.trim(),
        pos: pos.trim(),
        example: example.trim(),
        exampleBn: exampleBn.trim(),
        categoryId: 'custom',
        isCustom: true,
        deckId: deck.id,
      ),
    );
    deck.updatedAt = DateTime.now().millisecondsSinceEpoch;
    decks.refresh();
    await store.saveDecks(decks.toList());
  }

  Future<void> editCard(
    Deck deck,
    WordCard old, {
    required String word,
    required String meaning,
    String pos = '',
    String example = '',
    String exampleBn = '',
  }) async {
    final i = deck.cards.indexWhere((c) => c.id == old.id);
    if (i < 0) return;
    deck.cards[i] = WordCard(
      id: old.id,
      word: word.trim(),
      meaning: meaning.trim(),
      pos: pos.trim(),
      example: example.trim(),
      exampleBn: exampleBn.trim(),
      categoryId: 'custom',
      isCustom: true,
      deckId: deck.id,
    );
    deck.updatedAt = DateTime.now().millisecondsSinceEpoch;
    decks.refresh();
    await store.saveDecks(decks.toList());
  }

  Future<void> deleteCard(Deck deck, WordCard card) async {
    deck.cards.removeWhere((c) => c.id == card.id);
    deck.updatedAt = DateTime.now().millisecondsSinceEpoch;
    favorites.remove(card.id);
    known.remove(card.id);
    decks.refresh();
    favorites.refresh();
    known.refresh();
    await store.saveDecks(decks.toList());
    await store.saveFavorites(favorites.toSet());
    await store.saveKnown(Map.of(known));
  }

  // ---- settings ----
  Future<void> setLanguage(String v) async {
    language.value = v;
    await store.setLanguage(v);
    await Get.updateLocale(Locale(v));
  }

  ThemeMode get themeMode => switch (themeModeName.value) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  Future<void> setThemeMode(String v) async {
    themeModeName.value = v;
    await store.setThemeMode(v);
    Get.changeThemeMode(themeMode);
  }

  Future<void> setAnimatedTheme(String v) async {
    animatedTheme.value = v;
    await store.setAnimatedTheme(v);
  }

  Future<void> setDailyGoal(int v) async {
    dailyGoal.value = v.clamp(5, 200);
    await store.setDailyGoal(dailyGoal.value);
  }

  Future<void> setTtsRate(double v) async {
    ttsRate.value = v;
    await store.setTtsRate(v);
  }

  Future<void> setProfileName(String v) async {
    profileName.value = v.trim();
    await store.setProfileName(v);
  }

  Future<bool> setReminder(bool on, {int? hour, int? minute}) async {
    if (hour != null && minute != null) {
      reminderHour.value = hour;
      reminderMinute.value = minute;
      await store.setReminderTime(hour, minute);
    }
    if (on) {
      final ok = await reminder.scheduleDaily(
        hour: reminderHour.value,
        minute: reminderMinute.value,
        title: 'Flash Cards',
        body: 'reminder_body'.tr,
      );
      if (!ok) return false;
    } else {
      await reminder.cancel();
    }
    reminderOn.value = on;
    await store.setReminderOn(on);
    return true;
  }

  Future<void> speak(String text) async {
    final ok = await tts.speak(text, rate: ttsRate.value);
    if (!ok) {
      Get.snackbar(
        'app_name'.tr,
        'tts_unavailable'.tr,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}

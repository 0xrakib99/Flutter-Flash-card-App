import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../data/words.dart';
import '../models.dart';

/// Single Hive-backed store. All user data lives in one box as JSON strings
/// so backup export/import is a straight, versioned copy of the same shape.
class Store {
  static const boxName = 'flashcards';
  static const backupVersion = 1;

  final Box box;
  Store(this.box);

  static Future<Store> open() async {
    final box = await Hive.openBox(boxName);
    return Store(box);
  }

  // ---- generic helpers ----
  T _read<T>(String key, T fallback, T Function(dynamic) parse) {
    final raw = box.get(key);
    if (raw == null) return fallback;
    try {
      return parse(jsonDecode(raw as String));
    } catch (_) {
      return fallback;
    }
  }

  Future<void> _write(String key, Object value) =>
      box.put(key, jsonEncode(value));

  // ---- settings ----
  String get language => box.get('language', defaultValue: 'bn') as String;
  Future<void> setLanguage(String v) => box.put('language', v);

  String get themeMode =>
      box.get('themeMode', defaultValue: 'system') as String;
  Future<void> setThemeMode(String v) => box.put('themeMode', v);
  String get animatedTheme =>
      box.get('animatedTheme', defaultValue: 'none') as String;
  Future<void> setAnimatedTheme(String v) => box.put('animatedTheme', v);

  int get dailyGoal => (box.get('dailyGoal', defaultValue: 20) as num).toInt();
  Future<void> setDailyGoal(int v) => box.put('dailyGoal', v.clamp(5, 200));

  double get ttsRate =>
      (box.get('ttsRate', defaultValue: 0.45) as num).toDouble();
  Future<void> setTtsRate(double v) => box.put('ttsRate', v.clamp(0.2, 0.9));

  bool get reminderOn => box.get('reminderOn', defaultValue: false) as bool;
  Future<void> setReminderOn(bool v) => box.put('reminderOn', v);

  int get reminderHour =>
      (box.get('reminderHour', defaultValue: 20) as num).toInt();
  int get reminderMinute =>
      (box.get('reminderMinute', defaultValue: 0) as num).toInt();
  Future<void> setReminderTime(int h, int m) async {
    await box.put('reminderHour', h);
    await box.put('reminderMinute', m);
  }

  String get profileName => box.get('profileName', defaultValue: '') as String;
  Future<void> setProfileName(String v) => box.put('profileName', v.trim());

  // ---- favorites ----
  Set<String> get favorites => _read(
    'favorites',
    <String>{},
    (d) => (d as List).map((e) => e as String).toSet(),
  );
  Future<void> saveFavorites(Set<String> v) => _write('favorites', v.toList());

  // ---- known / learning state ----
  Map<String, KnownEntry> get known => _read('known', <String, KnownEntry>{}, (
    d,
  ) {
    final m = Map<String, dynamic>.from(d as Map);
    return m.map(
      (k, v) =>
          MapEntry(k, KnownEntry.fromJson(Map<String, dynamic>.from(v as Map))),
    );
  });
  Future<void> saveKnown(Map<String, KnownEntry> v) =>
      _write('known', v.map((k, e) => MapEntry(k, e.toJson())));

  // ---- custom decks ----
  List<Deck> get decks => _read(
    'decks',
    <Deck>[],
    (d) => (d as List)
        .map((e) => Deck.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(),
  );
  Future<void> saveDecks(List<Deck> v) =>
      _write('decks', v.map((d) => d.toJson()).toList());

  // ---- study stats: yyyy-MM-dd -> cards studied that day ----
  Map<String, int> get studyDays => _read('studyDays', <String, int>{}, (d) {
    final m = Map<String, dynamic>.from(d as Map);
    return m.map((k, v) => MapEntry(k, (v as num).toInt()));
  });
  Future<void> saveStudyDays(Map<String, int> v) => _write('studyDays', v);

  List<QuizResult> get quizHistory => _read(
    'quizHistory',
    <QuizResult>[],
    (d) => (d as List)
        .map((e) => QuizResult.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList(),
  );
  Future<void> saveQuizHistory(List<QuizResult> v) =>
      _write('quizHistory', v.map((q) => q.toJson()).toList());

  // ---- backup ----
  Map<String, dynamic> exportBackup() => {
    'app': 'flashcards-bd',
    'version': backupVersion,
    'exportedAt': DateTime.now().millisecondsSinceEpoch,
    'profileName': profileName,
    'language': language,
    'themeMode': themeMode,
    'animatedTheme': animatedTheme,
    'dailyGoal': dailyGoal,
    'ttsRate': ttsRate,
    'reminderOn': reminderOn,
    'reminderHour': reminderHour,
    'reminderMinute': reminderMinute,
    'favorites': favorites.toList(),
    'known': known.map((k, e) => MapEntry(k, e.toJson())),
    'decks': decks.map((d) => d.toJson()).toList(),
    'studyDays': studyDays,
    'quizHistory': quizHistory.map((q) => q.toJson()).toList(),
  };

  /// Validates [data] without mutating anything. Throws [FormatException]
  /// with a user-readable reason when the file is not a usable backup.
  static Map<String, dynamic> validateBackup(dynamic data) {
    if (data is! Map) throw const FormatException('not a backup file');
    final m = Map<String, dynamic>.from(data);
    if (m['app'] != 'flashcards-bd') {
      throw const FormatException('not a Flash Cards backup');
    }
    final v = (m['version'] as num?)?.toInt();
    if (v == null) {
      throw const FormatException('missing version');
    }
    if (v > backupVersion) {
      throw const FormatException('backup is from a newer app version');
    }
    return m;
  }

  /// Preview counts shown before the user confirms an import.
  static Map<String, int> backupPreview(Map<String, dynamic> m) => {
    'favorites': ((m['favorites'] as List?) ?? []).length,
    'known': ((m['known'] as Map?) ?? {}).length,
    'decks': ((m['decks'] as List?) ?? []).length,
    'cards': ((m['decks'] as List?) ?? []).fold<int>(
      0,
      (s, d) => s + (((d as Map)['cards'] as List?) ?? []).length,
    ),
  };

  /// Merge import: favorites union, known/decks last-write-wins by
  /// timestamp, study days keep the larger count, quiz history union.
  /// Importing the same file twice changes nothing the second time.
  Future<void> importBackup(Map<String, dynamic> m) async {
    final fav = favorites
      ..addAll(((m['favorites'] as List?) ?? []).map((e) => e as String));
    await saveFavorites(fav);

    final kn = known;
    final incomingKnown = Map<String, dynamic>.from((m['known'] as Map?) ?? {});
    incomingKnown.forEach((k, v) {
      final e = KnownEntry.fromJson(Map<String, dynamic>.from(v as Map));
      final cur = kn[k];
      if (cur == null || e.updatedAt > cur.updatedAt) {
        kn[k] = e;
      }
    });
    await saveKnown(kn);

    final dk = decks;
    for (final raw in ((m['decks'] as List?) ?? [])) {
      final inc = Deck.fromJson(Map<String, dynamic>.from(raw as Map));
      final i = dk.indexWhere((d) => d.id == inc.id);
      if (i < 0) {
        dk.add(inc);
      } else if (inc.updatedAt > dk[i].updatedAt) {
        dk[i] = inc;
      }
    }
    await saveDecks(dk);

    final days = studyDays;
    Map<String, dynamic>.from((m['studyDays'] as Map?) ?? {}).forEach((k, v) {
      final c = (v as num).toInt();
      if (c > (days[k] ?? 0)) {
        days[k] = c;
      }
    });
    await saveStudyDays(days);

    final hist = quizHistory;
    final seen = hist.map((q) => '${q.dateMs}-${q.score}-${q.total}').toSet();
    for (final raw in ((m['quizHistory'] as List?) ?? [])) {
      final q = QuizResult.fromJson(Map<String, dynamic>.from(raw as Map));
      if (seen.add('${q.dateMs}-${q.score}-${q.total}')) hist.add(q);
    }
    hist.sort((a, b) => a.dateMs.compareTo(b.dateMs));
    await saveQuizHistory(hist);

    if ((m['profileName'] as String?)?.isNotEmpty ?? false) {
      await setProfileName(m['profileName'] as String);
    }
    if (m['dailyGoal'] is num) {
      await setDailyGoal((m['dailyGoal'] as num).toInt());
    }
    if (m['language'] is String) {
      await setLanguage(m['language'] as String);
    }
    if (m['themeMode'] is String) {
      await setThemeMode(m['themeMode'] as String);
    }
    if (m['animatedTheme'] is String) {
      await setAnimatedTheme(m['animatedTheme'] as String);
    }
    if (m['ttsRate'] is num) {
      await setTtsRate((m['ttsRate'] as num).toDouble());
    }
  }
}

/// All cards the user can study: built-in vocabulary + custom deck cards.
List<WordCard> allCards(List<Deck> decks) => [
  ...builtInWords,
  for (final d in decks) ...d.cards,
];

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Current streak in days. Today counts if studied; otherwise the streak
/// is measured ending yesterday so it does not reset before studying.
int streakDays(Map<String, int> studyDays, DateTime now) {
  var cursor = DateTime(now.year, now.month, now.day);
  if ((studyDays[dayKey(cursor)] ?? 0) == 0) {
    cursor = cursor.subtract(const Duration(days: 1));
  }
  var streak = 0;
  while ((studyDays[dayKey(cursor)] ?? 0) > 0) {
    streak++;
    cursor = cursor.subtract(const Duration(days: 1));
  }
  return streak;
}

# Flash Cards

Learn English vocabulary with Bangla meanings — a Flutter flashcard app by
Rakib Al Hasan (Code Craft BD).

## Features

- **793 built-in words** across the **8 parts of speech** (Noun 318,
  Pronoun 59, Verb 106, Adjective 84, Adverb 60, Preposition 56,
  Conjunction 55, Interjection 55), each with Bangla meaning, a complete
  English example sentence and its complete Bangla translation
- Flashcard study with flip animation, "I know / I don't know" marking,
  shuffle and session summary
- **Verb cards**: one card shows the verb, Bangla meaning, the
  Present (V1) / Past (V2) / Past Participle (V3) / V+ing forms table
  and 3 example sentences (present, past, future/continuous), each
  with its Bangla translation; the app logo sits centered in the
  AppBar with the screen title below it and the settings gear on
  the right
- **Quiz**: 10-question multiple choice per category or all words, with
  score, wrong-answer review and saved history
- Search in English or Bangla
- Favorites, learned tracking, daily goal, day streak and 7-day progress
- English pronunciation (device text-to-speech) with adjustable speed
- **My decks**: create your own decks and cards (full CRUD)
- Daily study reminder notification
- Backup export/import as a local JSON file (merge, no account needed)
- Bangla + English UI, light/dark/system theme
- Everything is stored locally with Hive — works offline (except nothing
  needs the internet at all)

## Run

```bash
flutter pub get
flutter run
```

## Build

```bash
flutter build apk --release --target-platform android-arm64
flutter build web --release
```

App ID: `com.rakib.flashcards` · Version 1.0.0+4

Note: launcher/web icon PNGs are generated artwork; if they are missing
after a fresh clone, regenerate them from `assets/icon.png` sizes
48/72/96/144/192/512 into the Android `mipmap-*` folders and `web/icons/`.

# Flash Cards

Learn English vocabulary with Bangla meanings — a Flutter flashcard app by
Rakib Al Hasan (Code Craft BD).

## Features

- **520 built-in words** across 10 categories (Daily Life, Food & Drink,
  Travel, Education, Technology, Nature, Health, Business & Work, Common
  Verbs, Adjectives), each with Bangla meaning, part of speech and an
  example sentence
- Flashcard study with flip animation, "I know / I don't know" marking,
  shuffle and session summary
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

App ID: `com.rakib.flashcards` · Version 1.0.0+1

Note: launcher/web icon PNGs are generated artwork; if they are missing
after a fresh clone, regenerate them from `assets/icon.png` sizes
48/72/96/144/192/512 into the Android `mipmap-*` folders and `web/icons/`.

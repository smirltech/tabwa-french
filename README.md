# Tabwa-French

A collaborative Tabwa–French dictionary app. Anyone can search words in both
directions; registered contributors can add words, translations, examples and
pronunciation audio. The backend lives in
[smirltech/tabwa-french-api](https://github.com/smirltech/tabwa-french-api).

## Stack

- Flutter (stable channel, Dart 3.6+)
- GetX for state, routing and translations
- Targets Android, iOS, web and Windows

## Getting started

```bash
flutter pub get
flutter run
```

The API base URL is set in `lib/system/database/configs.dart`.

## Release signing (Android)

Put your keystore details in `android/key.properties` (not committed):

```
storePassword=...
keyPassword=...
keyAlias=...
storeFile=/path/to/keystore.jks
```

Without it, release builds are signed with the debug key.

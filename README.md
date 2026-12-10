# octimemo

Quick memos for Android. Open the app, type, done.

octimemo is a single-screen notes app built around one idea: getting a
thought down should take no more than a second. The input field is always
on screen, every action is a swipe or a tap within reach of your thumb, and
your notes stay on your device.

## Features

- **Always-ready input.** The text field is always on screen; type and
  send, no extra screens.
- **Swipe actions.**
  - Swipe right to edit a note.
  - Swipe left to delete it, with **Undo** in case you didn't mean to.
- **Long-press** a note to copy its text to the clipboard.
- **Filter** by a search query, by creation date, or both at once.
- **Backup and restore.** Export all notes to a JSON file and import them
  back, on the same phone or another one. Importing skips notes you already
  have, so importing the same file twice is safe.
- **Handles long histories.** The newest notes appear at once and older ones
  load behind them, so the app stays fast with tens of thousands of notes.
- **Private by design.** Notes are stored locally in SQLite. The app has no
  account, no sync and no network access.
- **Translated** into English, Russian, Ukrainian, Serbian, German, French,
  Spanish, Italian, Portuguese, Dutch, Arabic, Chinese, Japanese, Korean and
  Thai.

## Install

Download the APK for your phone from the
[latest release](https://github.com/lumpsoid/octimemo/releases/latest):

| File                            | For                                      |
| ------------------------------- | ---------------------------------------- |
| `octimemo-X.Y.Z-arm64-v8a.apk`   | Almost every phone from the last decade  |
| `octimemo-X.Y.Z-armeabi-v7a.apk` | Older 32-bit phones                      |
| `octimemo-X.Y.Z-x86_64.apk`      | Emulators and x86 devices                |

Each release also carries a `SHA256SUMS` file to check the download:

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

Updates install over the previous version and keep your notes. Still,
export a backup before major updates.

## Backup format

An export is a plain JSON file named `notes_export_YYYY-M-D.json`:

```json
{
  "version": 2,
  "notes": [
    {
      "id": 1733832000000000,
      "body": "Buy milk",
      "dateCreated": 1733832000000000,
      "dateModified": 1733832000000000
    }
  ]
}
```

`id` and the dates are microseconds since the Unix epoch. Files from older
versions of the app (without `version`) still import.

## Build from source

You need [Flutter](https://docs.flutter.dev/get-started/install) and the
Android SDK.

```sh
git clone https://github.com/lumpsoid/octimemo.git
cd octimemo
flutter pub get
flutter build apk --release --flavor production -t lib/main_production.dart
```

The APK lands in `build/app/outputs/flutter-apk/`. A release build needs a
signing key: point `ANDROID_KEYSTORE_PATH`, `ANDROID_KEYSTORE_ALIAS`,
`ANDROID_KEYSTORE_PASSWORD` and `ANDROID_KEYSTORE_PRIVATE_KEY_PASSWORD` at
your own keystore. An APK signed with your key won't update over an official
release, so export your notes and uninstall first.

To run a development build on a connected device:

```sh
flutter run --flavor development -t lib/main_development.dart
```

The `development` and `staging` flavors install next to the production app
under their own IDs, so they never touch your real notes.

## Contributing

Bug reports and ideas are welcome in
[issues](https://github.com/lumpsoid/octimemo/issues). Before sending a pull
request, make sure these pass:

```sh
dart format --set-exit-if-changed lib test
flutter analyze
flutter test
```

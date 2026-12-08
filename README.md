# Medic Metaverse

Flutter app for uploading and analysing lab tests and keeping a personal health record.

- **Android application ID:** `com.medicmetaverse.app`
- **Dart package:** `medic_metaverse`

## Branches

| Branch | Purpose |
|---|---|
| `production` | Released code only. Updated by pull request from `stage`; every release is tagged (`v1.0.0`, …). |
| `stage` | Day-to-day integration and testing. Default branch. |
| `feature/*`, `fix/*` | One piece of work each; merged into `stage` by pull request. |

## Running

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# Against the real API
flutter run

# Against the built-in mock API
flutter run --dart-define=USE_MOCKS=true
```

## Release build

Release signing reads `android/key.properties` (not committed):

```properties
storePassword=...
keyPassword=...
keyAlias=...
storeFile=C:\\path\\to\\upload-key.jks
```

```bash
flutter build apk --release
```

Without `key.properties` the release build falls back to the debug key and prints a warning. Never publish such a build.

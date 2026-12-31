# DamageVA

**DamageVA** is a modern Material 3 Flutter application for disaster damage logging, photo documentation, severity tracking, safety preparedness, and emergency response.

## Features

- **Modern Material 3 Theme:** White, lavender, indigo, and green palette with full **System / Light / Dark** mode switching.
- **Rounded 4-Tab Navigation:** **Home**, **Damage Log**, **Safety**, and **Settings**.
- **DamageVA Dashboard:** Live statistics (`Total Reports`, `Pending`, `Resolved`, `Safety Score`) synced from SQLite with pull-to-refresh and quick actions.
- **Damage Log & Details:**
  - Full CRUD (Add, View, Edit, Delete with confirmation dialog).
  - Multi-photo capture & gallery picker (`image_picker`) with 3-column grid preview and remove button.
  - Color-coded **Severity** indicators (`Low` green, `Medium` orange, `High` red).
  - Colored **Status** labels (`Reported`, `Under Repair`, `Resolved`).
  - Fast search bar and horizontal **Severity** & **Category** filter chips.
- **Disaster Safety Hub:**
  - Disaster Safety Guide for **Floods**, **Fires**, **Earthquakes**, and **Storms**.
  - Interactive **Emergency Preparation Checklist** (`Food`, `Water`, `Torch`, `First Aid Kit`, etc.) with progress tracking.
  - **Indian Emergency Contacts** (`112`, `100`, `101`, `108`, `1078`, `1091`, `1098`) with tap-to-call (`url_launcher`).
  - **Disaster Response Guide** covering **Before**, **During**, and **After** phases.
- **Local Persistence:** SQLite database (`sqflite`) storing all damage records and photo paths across app restarts.
- **Settings & Validation:** Editable profile dialog, live theme mode switcher, safety alerts toggle, and strong form validation with error/success feedback.

## Project Structure

```text
lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── services/
│   └── damage_database.dart
└── screens/
    ├── dashboard_screen.dart
    ├── damage_log_screen.dart
    ├── add_damage_record_screen.dart
    ├── damage_detail_screen.dart
    ├── guide_screen.dart
    ├── emergency_checklist_screen.dart
    ├── emergency_contacts_screen.dart
    ├── disaster_response_screen.dart
    └── settings_screen.dart
```

## Permissions (Android)

Configured in `android/app/src/main/AndroidManifest.xml`:
- `CAMERA` — Capture damage photos directly from the camera.
- `READ_MEDIA_IMAGES` / `READ_EXTERNAL_STORAGE` — Attach existing damage photos from the device gallery.
- `CALL_PHONE` — Tap-to-call emergency helpline numbers.

## App Icon & Splash Screen

- **Launcher Icon:** Configured via `flutter_launcher_icons` in `pubspec.yaml` pointing to `../assets/icon.png`. Run:
  ```bash
  dart run flutter_launcher_icons
  ```
- **Splash Screen:** Uses Android's `launch_background.xml` in `android/app/src/main/res/drawable/`.

## Building the Android APK

> **Note:** **EAS Build** is designed for Expo/React Native projects. Since **DamageVA** is a Flutter app, build the Android APK using Flutter CLI:

```bash
flutter pub get
flutter test
flutter build apk --release
```

The release APK will be generated at:
```text
build/app/outputs/flutter-apk/app-release.apk
```

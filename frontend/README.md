# Flutter Android application

The mobile app handles sign-in, allergy selection, image capture, scan progress, and results. Analysis runs on the backend.

## Contents

- `lib/`: screens, services, shared widgets, and application entry points.
- `android/`: Android platform integration and build settings.
- `assets/images/`: application logo.
- `test/`: widget and unit tests.

## Setup and run

Use Flutter 3.47.5 / Dart 3.13.4, Android SDK, and JDK 21. Run `flutter doctor` and start an Android emulator.

Obtain the matching Firebase Android client files from the team and place them at:

- `android/app/google-services.json` for the base app.
- `android/app/src/misbar2/google-services.json` for the `misbar2` flavor.

With an authorized Google Cloud account, start the proxy in one terminal and keep it running:

```sh
gcloud run services proxy misbar-consolidated-test-20261101 --project=project-51f11627-cb56-4c1e-978 --region=us-central1 --port=8080
```

In another terminal, from `frontend/`:

```sh
flutter pub get
flutter run --flavor misbar2 --dart-define=MISBAR_SECOND_COPY=true --dart-define=MISBAR_API_BASE_URL=http://10.0.2.2:8080
```

Sign in, select allergies, and choose Dish Scan or Label Scan. The `misbar2` package is `com.example.flutter_application_1.misbar2` and supports debug builds only. Keep its existing package and signing identity.

## Offline preview

From `frontend/`, run this to view the UI using fictional data without Firebase configuration or live services:

```sh
flutter run --target lib/main_dish_preview.dart --dart-define=MISBAR_DISH_PREVIEW=true --dart-define=MISBAR_API_BASE_URL=https://misbar-ui.invalid
```

## Tests

After resolving dependencies, run from `frontend/`:

```sh
flutter analyze --no-pub
flutter test --no-pub
```

Tests use fixtures and do not verify live provider connectivity. See [the setup guide](../docs/STUDENT_SETUP.md) for device setup and troubleshooting.

# Developer setup

## Prerequisites

Use Flutter 3.47.5 / Dart 3.13.4, JDK 21, Android Studio with Android SDK and an emulator, Git, and Python 3.14 for the Linux backend workflow. The Flutter revision is recorded in `deployment/policy.json`. Java/Kotlin compilation targets Java 17 bytecode; JDK 21 is the development/CI toolchain.

Use WSL/Linux for the full backend suite. The combined runner's socket guard and historical migration helper have Windows incompatibilities. The frontend can be developed on Windows.

## Clone the current project

Choose one command for your system. The Windows command persists LF checkout behavior for future operations in this clone, preserving byte-level data and runtime hashes.

```sh
# Linux/macOS
git clone https://github.com/hetaf234/2026-GP1-1.git
```

```powershell
# Windows PowerShell
git clone --config core.autocrlf=false https://github.com/hetaf234/2026-GP1-1.git
```

```sh
cd 2026-GP1-1
git switch main
```

Use `main` as the reference for setup. See [the branch guide](COLLABORATION.md) for the synchronized development branches and their history.

## Backend checks on Linux/WSL

From the repository root:

```sh
python3.14 -m venv .venv
. .venv/bin/activate
python -m pip install --extra-index-url https://download.pytorch.org/whl/cpu -r deployment/test-requirements.txt -c deployment/requirements.lock.txt
python deployment/validate_data.py
python deployment/secret_scan.py
python deployment/validate_preparation.py
python deployment/run_checks.py --backend
```

The preparation validator requires Bash. These checks do not start the server or call paid scan services. The separate [Firestore emulator tests](../security_tests/README.md) require Node.js, Java, and Firebase CLI.

Do not reuse a Windows virtual environment from WSL or the reverse. On Windows, keep environment paths short if installing PyTorch. A hash mismatch after CRLF conversion does not establish a change to the approved Git data; preserve original bytes rather than updating approved hashes to match converted text.

## Flutter checks

Run `flutter doctor`, resolve SDK/license checks, and create an Android virtual device in Android Studio. Accept SDK licenses with `flutter doctor --android-licenses`, start the emulator, and confirm it appears in `flutter devices`.

From the repository root:

```sh
cd frontend
flutter pub get
flutter analyze --no-pub
flutter test --no-pub
```

Wrapper scripts/JAR, SDK-specific `local.properties`, caches, and build outputs are generated locally and excluded from Git. Do not assume a checked-in `./gradlew` exists. The Gradle version is selected by `android/gradle/wrapper/gradle-wrapper.properties`.

## Firebase-connected application

Obtain approved client files from the owner or authorized Firebase console and put them at the existing paths:

- `frontend/android/app/google-services.json` for the base package.
- `frontend/android/app/src/misbar2/google-services.json` for `com.example.flutter_application_1.misbar2`.

These are Android client configuration files. Service-account and signing keys stay outside Git. The offline preview does not need these files.

Install Google Cloud CLI for the proxy. An authorized teammate starts this command in one terminal and keeps it running:

```sh
gcloud run services proxy misbar-consolidated-test-20261101 --project=project-51f11627-cb56-4c1e-978 --region=us-central1 --port=8080
```

In a second terminal, from the repository's `frontend` directory:

```sh
flutter run --flavor misbar2 --dart-define=MISBAR_SECOND_COPY=true --dart-define=MISBAR_API_BASE_URL=http://10.0.2.2:8080
```

Use an authorized Firebase testing account. The proxy requires existing cloud authentication and invocation permission. `10.0.2.2` reaches the emulator's host. Physical Android devices use the documented ADB reverse path; see [BACKEND_CONNECTIVITY.md](BACKEND_CONNECTIVITY.md). A wireless distribution endpoint is not configured in the repository.

## Offline UI preview

From `frontend`:

```sh
flutter run --target lib/main_dish_preview.dart --dart-define=MISBAR_DISH_PREVIEW=true --dart-define=MISBAR_API_BASE_URL=https://misbar-ui.invalid
```

This debug preview uses fictional in-memory identity and results. It does not demonstrate real login, OCR, model inference, or provider connectivity. Use a fresh development emulator; do not replace the owner's signed phone installation with a different debug key.

## Model-enabled backend

See [../deployment/README.md](../deployment/README.md) for assembling the runtime overlay and loading models in a Linux AMD64 container. The private base, mandatory human-review records, and server secrets are not supplied by cloning Git. Migration, deployment, APK signing, and tester invitations are not setup steps.

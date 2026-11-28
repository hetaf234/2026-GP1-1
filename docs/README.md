# Development checks

For complete application setup and emulator/USB phone instructions, use the [main README](../README.md#run-the-application).

These checks are optional for running the app against the existing cloud backend.

## Flutter tests

After completing the application setup, run from `frontend/`:

```sh
flutter analyze --no-pub
flutter test --no-pub
```

The tests use fixtures and mocks; they do not verify live analysis services.

## Backend tests

Use Python **3.14** on Linux/WSL. Windows users should create a separate environment inside WSL; do not reuse a Windows virtual environment. These commands require Bash.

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

The checks validate data and run mocked tests without starting the server or making paid scan calls. Preserve the checkout's LF line endings; do not update approved hashes just to match a CRLF conversion.

[Firestore Rules tests](../security_tests/README.md) use a local emulator and have their own Java/Node.js prerequisites.

## Optional offline UI preview

From `frontend/`, with Flutter dependencies installed and a development emulator running:

```sh
flutter run --target lib/main_dish_preview.dart --dart-define=MISBAR_DISH_PREVIEW=true --dart-define=MISBAR_API_BASE_URL=https://misbar-ui.invalid
```

This uses fictional identity and scan results. It does not need Firebase client files or live services, and does not demonstrate real login or analysis. Use a development emulator for the preview.

## Building the backend

To build and run the backend itself, see [backend runtime](../deployment/README.md). That separate workflow needs the private model image, required human-review records, and server credentials.

Automated deployment and APK distribution templates are disabled. Updating GitHub alone does not update the running backend or an installed app.

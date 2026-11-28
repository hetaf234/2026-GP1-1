# Misbar

## Introduction

Misbar is a Flutter Android application that helps users identify potential allergens in prepared dishes and packaged-food labels. Results are compared with each user's saved allergies to provide personalized information.

- **Dish analysis:** Sightengine quality checks, DINOv2 classification and OOD detection, reference ingredient data, and Claude ingredient analysis.
- **Label analysis:** Sightengine quality checks, Google Cloud Vision OCR, OpenFoodFacts ingredient extraction, and allergen matching.

The FastAPI backend performs analysis; Firebase Authentication manages sign-in, and Firestore stores user profiles and allergies. Results indicate potential allergens and do not guarantee that a food is safe to eat.

**Repository:** [hetaf234/2026-GP1-1](https://github.com/hetaf234/2026-GP1-1). Use `main` for the current source and instructions.

## Team

| Student | ID |
|---|---|
| Hetaf Almazroa | 445200317 |
| Bodur Albarqi | 445201994 |
| Joud BinFaris | 445201208 |
| Deyma Alseghayir | 445201224 |

## Project structure

| Directory | Contents |
|---|---|
| `frontend/` | Flutter Android application |
| `backend/` | Dish and label analysis services |
| `data/` | Dish ingredients, allergens, and display names |
| `deployment/` | Backend runtime and build tools |
| `docs/` | Link to the main setup and test guide |
| `security_tests/` | Firestore Rules tests |
| `.github/` | Pull-request template and disabled workflows |

## Technologies used

- **Mobile:** Dart with Flutter; Java for native Android capture integration.
- **Backend and models:** Python and FastAPI provide the API; PyTorch and Hugging Face Transformers run the models.
- **Authentication and storage:** Firebase Authentication manages sign-in; Cloud Firestore stores profiles and allergies.
- **Cloud and analysis services:** Cloud Run hosts the backend; Google Cloud Vision reads label text, Sightengine checks image quality, and Claude analyzes dish ingredients.

## Run the application

These instructions connect the Android app to the existing testing backend on Cloud Run. Internet access is required. You do not need to download models or start a local Python server.

Follow steps 1–4, then choose **either the emulator or the USB phone** in step 5.

### 1. Prepare the computer

Install Git, Flutter **3.47.5 / Dart 3.13.4**, Android Studio with the Android SDK and Platform Tools (`adb`), JDK **21**, and Google Cloud CLI (`gcloud`). These are the toolchain versions recorded for this project.

Check the tools in a terminal:

```sh
git --version
flutter doctor
adb version
gcloud --version
```

Resolve the Android toolchain issues reported by `flutter doctor`. If Android licenses are missing, run:

```sh
flutter doctor --android-licenses
```

If `adb` is not found, add the Android SDK's `platform-tools` directory to your PATH.

You also need the team's Firebase Android client configuration files and a Google Cloud account with permission to invoke the testing service. Ask the project owner for these before continuing.

### 2. Download the project

Run from the directory where you want to keep the project. The command preserves the data files' original line endings on Windows as well as macOS/Linux.

```sh
git clone --config core.autocrlf=false https://github.com/hetaf234/2026-GP1-1.git
cd 2026-GP1-1
git switch main
```

The repository must be accessible to your GitHub account. All paths below are relative to this repository.

### 3. Add Firebase configuration and dependencies

Obtain the existing client files for Firebase project `misbar-ebea2` from the team and place them at:

| File | Application |
|---|---|
| `frontend/android/app/google-services.json` | Base Android app |
| `frontend/android/app/src/misbar2/google-services.json` | `com.example.flutter_application_1.misbar2` |

Keep these paths and the existing app identity. Do not substitute a service-account key for an Android client file.

From the repository root:

```sh
cd frontend
flutter pub get
```

### 4. Connect the computer to the backend

In **terminal 1**, sign in using the Google Cloud account that already has access:

```sh
gcloud auth login
```

Then start the proxy and **leave this terminal running**:

```sh
gcloud run services proxy misbar-consolidated-test-20261101 --project=project-51f11627-cb56-4c1e-978 --region=us-central1 --port=8080
```

The following steps use port **8080** throughout. The computer and its proxy must remain running while the app is used.

### 5A. Run on an Android emulator

1. Open Android Studio's Device Manager and start an Android emulator.
2. Open **terminal 2** in the repository's `frontend/` directory.
3. List the available Flutter devices:

```sh
flutter devices
```

Replace `EMULATOR_ID` below with the emulator ID from that list, then run:

```sh
flutter run -d EMULATOR_ID --flavor misbar2 --dart-define=MISBAR_SECOND_COPY=true --dart-define=MISBAR_API_BASE_URL=http://10.0.2.2:8080
```

The emulator uses `10.0.2.2` to reach the computer. No ADB reverse command is needed for this option.

### 5B. Run on a physical Android phone using USB

1. Enable Developer options and USB debugging on the phone.
2. Connect it to the computer with a data-capable USB cable.
3. Unlock the phone and accept the USB debugging prompt.
4. Open **terminal 2** in the repository's `frontend/` directory, then run:

```sh
adb devices
flutter devices
```

The phone must appear as `device` in ADB. Replace `DEVICE_SERIAL` in both commands below with its serial from the device list.

Forward the phone's port to the computer's proxy:

```sh
adb -s DEVICE_SERIAL reverse tcp:8080 tcp:8080
```

Build and run the application:

```sh
flutter run -d DEVICE_SERIAL --flavor misbar2 --dart-define=MISBAR_SECOND_COPY=true --dart-define=MISBAR_API_BASE_URL=http://127.0.0.1:8080
```

Keep the USB cable connected and terminal 1 running. Repeat the ADB reverse command after a phone restart or if the connection is lost.

If this phone already has Misbar 2 installed, use the same signing key for a compatible update. A different computer may use a different debug key; resolve a signing mismatch with the owner before replacing the existing installation.

### 6. Use Misbar

After the app opens, create an account or sign in, save your allergies, and select Dish Scan or Label Scan. Capture or select a photo and confirm analysis. The `misbar2` build is a debug application.

### Troubleshooting

| Problem | What to check |
|---|---|
| A command is not found | Install the tool and add it to PATH; reopen the terminal. |
| Firebase configuration is missing or the package does not match | Check both client-file paths in step 3 and obtain the matching files from the team. |
| Proxy authentication or permission error | Sign in with the authorized Google Cloud account. It needs invocation access to the specified testing service. |
| Port 8080 is already in use | Check for an existing proxy or another process using it. Use the same port in the proxy, app command, and USB forwarding. |
| Phone shows `unauthorized` | Unlock it and accept the USB debugging prompt. |
| Phone does not appear | Check USB debugging, the data cable, Android Platform Tools, and the device's USB driver on Windows. |
| App cannot reach the backend | Keep the proxy running. Emulator: use `10.0.2.2:8080`. USB phone: use `127.0.0.1:8080` and repeat ADB reverse. |
| Installation reports incompatible signatures | Use the signing key for the existing installation; do not uninstall it just to bypass the mismatch. |

## Development checks

These checks are optional for running the app against the existing cloud backend.

### Flutter tests

After completing the application setup, run from `frontend/`:

```sh
flutter analyze --no-pub
flutter test --no-pub
```

The tests use fixtures and mocks; they do not verify live analysis services.

### Backend tests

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

[Firestore Rules tests](security_tests/README.md) use a local emulator and have their own Java/Node.js prerequisites.

### Optional offline UI preview

From `frontend/`, with Flutter dependencies installed and a development emulator running:

```sh
flutter run --target lib/main_dish_preview.dart --dart-define=MISBAR_DISH_PREVIEW=true --dart-define=MISBAR_API_BASE_URL=https://misbar-ui.invalid
```

This uses fictional identity and scan results. It does not need Firebase client files or live services, and does not demonstrate real login or analysis. Use a development emulator for the preview.

### Building the backend

To build and run the backend itself, see [backend runtime](deployment/README.md). That separate workflow needs the private model image, required human-review records, and server credentials.

Automated deployment and APK distribution templates are disabled. Updating GitHub alone does not update the running backend or an installed app.

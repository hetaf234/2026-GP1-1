# Misbar

## Introduction

Misbar is a Flutter Android application that helps users identify potential allergens in prepared dishes and packaged-food labels. Results are compared with each user's saved allergies to provide personalized information.

- **Dish analysis:** Sightengine quality checks, DINOv2 classification and OOD detection, reference ingredient data, and Claude ingredient analysis.
- **Label analysis:** Sightengine quality checks, Google Cloud Vision OCR, OpenFoodFacts ingredient extraction, and allergen matching.

The FastAPI backend performs analysis; Firebase Authentication manages sign-in, and Firestore stores user profiles and allergies. Results indicate potential allergens and do not guarantee that a food is safe to eat.

**Repository:** [hetaf234/2026-GP1-1](https://github.com/hetaf234/2026-GP1-1). Use `main` for the current source and instructions. Earlier development branches are described in [the collaboration guide](docs/COLLABORATION.md).

## Team

| Student | ID |
|---|---|
| Hetaf Almazroa | 445200317 |
| Bodur Albarqi | 445201994 |
| Joud BinFaris | 445201208 |
| Deyma Alseghayir | 445201224 |

## Project structure

| Path | Contents |
|---|---|
| `frontend/` | Flutter application, Android integration, and tests |
| `backend/label_api/` | Profile, allergy, and label-analysis services |
| `backend/dish_pipeline/` | Dish inference source and model configuration |
| `data/` | Dish reference data and approved hashes |
| `deployment/` | Runtime assembly, checks, and release tooling |
| `security_tests/` | Local Firestore Rules tests |
| `docs/` | Setup, collaboration, and deployment guides |
| `.github/` | Pull-request template and disabled workflows |

## Technologies used

- **Mobile:** Dart with Flutter; Java for native Android capture integration.
- **Backend and models:** Python, FastAPI, PyTorch, and Hugging Face Transformers.
- **Authentication and storage:** Firebase Authentication and Cloud Firestore.
- **Cloud and analysis services:** Google Cloud Run, Google Cloud Vision, Sightengine, and Claude.

## Requirements

- Flutter 3.47.5 / Dart 3.13.4, Android Studio/Android SDK, and JDK 21.
- Git; Python 3.14 with Linux/WSL for the complete backend test suite.
- Google Cloud CLI and authorized backend access for live analysis.

Firebase Android client files must be supplied by the team at the existing paths:

- `frontend/android/app/google-services.json`
- `frontend/android/app/src/misbar2/google-services.json`

The backend's model weights, human-review records, and service credentials are supplied through its private runtime environment. They are not included in a source clone. Building the model-enabled backend requires Docker with Linux AMD64 support and authorized access to the private base image; see [the runtime guide](deployment/README.md).

## Setup and run

Clone with LF line endings to preserve the approved file hashes:

```sh
git clone --config core.autocrlf=false https://github.com/hetaf234/2026-GP1-1.git
cd 2026-GP1-1
```

Start an Android emulator and confirm the development environment with `flutter doctor`. Add the approved Firebase client files. In one terminal, authenticate Google Cloud CLI with an authorized account and keep this proxy running:

```sh
gcloud run services proxy misbar-consolidated-test-20261101 --project=project-51f11627-cb56-4c1e-978 --region=us-central1 --port=8080
```

In a second terminal, from the repository root:

```sh
cd frontend
flutter pub get
flutter run --flavor misbar2 --dart-define=MISBAR_SECOND_COPY=true --dart-define=MISBAR_API_BASE_URL=http://10.0.2.2:8080
```

Sign in using an authorized testing account, select allergies, then choose Dish Scan or Label Scan. The emulator address `10.0.2.2` reaches the computer running the proxy.

For a UI-only preview without Firebase configuration or live services, run from `frontend/`:

```sh
flutter run --target lib/main_dish_preview.dart --dart-define=MISBAR_DISH_PREVIEW=true --dart-define=MISBAR_API_BASE_URL=https://misbar-ui.invalid
```

The preview uses fictional data. See [the setup guide](docs/STUDENT_SETUP.md) for full prerequisites, device setup, and troubleshooting.

## Tests

From `frontend/`, after `flutter pub get`:

```sh
flutter analyze --no-pub
flutter test --no-pub
```

For backend tests, run from the repository root in Linux/WSL:

```sh
python3.14 -m venv .venv
. .venv/bin/activate
python -m pip install --extra-index-url https://download.pytorch.org/whl/cpu -r deployment/test-requirements.txt -c deployment/requirements.lock.txt
python deployment/validate_data.py
python deployment/run_checks.py --backend
```

These backend tests use mocks rather than live analysis services. See [the security test guide](security_tests/README.md) for Firestore emulator checks.

## Documentation and contributions

Keep the repository accessible to the supervisor and examination committee. Each member should document their real contributions through commits and reviewed pull requests using their correct Git identity; see [the collaboration guide](docs/COLLABORATION.md).

GitHub Actions templates are currently disabled. Deployment and application distribution are documented in [the documentation index](docs/README.md). Keep server credentials, signing keys, and user records outside Git.

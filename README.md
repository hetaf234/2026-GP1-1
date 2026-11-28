# Misbar

## Purpose

Misbar is a Flutter Android application that helps signed-in users identify potential allergens in prepared dishes and packaged-food labels. It combines a FastAPI backend, Firebase Authentication and Firestore, local server-side models, and authorized external analysis services. Results describe possible allergens and always require user judgement before eating.

## Repository

The official project repository is [hetaf234/2026-GP1-1](https://github.com/hetaf234/2026-GP1-1). It must remain accessible to the project supervisor and examination committee.

### Branches

Use `main` for the current project source and setup instructions. The branches `fix/consistent-connection-error` and `prepare/misbar2-local-integration` retain earlier development work. Their changes are already represented in `main`, including equivalent commits with different hashes. Older branches still contain earlier documentation and files removed from `main`; they are not the current submission version.

## Team

| Student | ID |
|---|---:|
| Hetaf Almazroa | 445200317 |
| Bodur Albarqi | 445201994 |
| Joud BinFaris | 445201208 |
| Deyma Alseghayir | 445201224 |

## Contents

- `frontend/`: Flutter Android application, native Android capture code, and widget/unit tests.
- `backend/label_api/`: FastAPI routes for profiles, saved allergies, OCR, label analysis, and personalized results.
- `backend/dish_pipeline/`: prepared-dish classification, OOD detection, ingredient analysis, and model configuration.
- `data/`: approved dish ingredient and display-name data with SHA-256 identities.
- `deployment/`: reproducible runtime assembly, local checks, and disabled release tooling.
- `security_tests/`: Firestore Rules tests against a local demo emulator.
- `docs/`: setup, collaboration, connectivity, CI/CD, and release documentation.
- `.github/`: pull-request guidance and inactive workflow templates.

## Important Files

`frontend/lib/main.dart` starts the app. `backend/label_api/main.py` defines the label/profile API. `deployment/gateway.py` adds the dish endpoint and readiness lifecycle. `deployment/policy.json` records approved identities and disabled release gates. `data/approved-hashes.json` prevents stale data from silently entering a build.

## How It Works

The Android app signs in with Firebase Authentication and sends the image and Firebase ID token to FastAPI. The backend verifies the token, reads the user's saved allergies from Firestore, and runs either the dish or label workflow. Dish and label processing support Server-Sent Events (SSE), while the existing JSON responses remain supported. The backend is IAM-private, so authorized development access uses a local Cloud Run proxy. Large model weights and the mandatory human-review registry remain in the digest-pinned private runtime image and are not stored in Git.

## When to Modify

Edit screens/services under frontend for UI or client behavior, label API modules for API changes, and approved JSON with its hash file for reviewed data updates. Frozen model configuration and artifacts require separate approval. Follow docs/COLLABORATION.md; humans own commits, pushes, PRs and merges.

## Dependencies

Flutter 3.47.5, Dart 3.13.4, Android Studio/Android SDK, JDK 21, Python 3.14, and Git are required for the complete development workflow. Backend tests install from `deployment/test-requirements.txt` under `deployment/requirements.lock.txt`. A full model-enabled backend build additionally requires authorized access to the pinned private Artifact Registry base.

## Important Notes

This repository must remain **Public** for the graduation-project committee. No GitHub Actions workflow is currently active: template names end in `.yml.disabled`, and all cloud release flags are false. The disabled publishing guards still require review before any future activation. Credentials, signing keys, user backups, private human-review records, and model weights must never be committed. See [the public repository review](docs/PUBLIC_REPOSITORY_REVIEW.md).

## Required external configuration

This repository includes the Flutter application, backend services, inference source, lightweight reference data, tests, and runtime assembly scripts. A clone alone cannot run the full analysis service: it also requires the following configuration and authorized runtime artifacts:

- Firebase Android client files are local configuration. Obtain the approved files from the project owner and place them at `frontend/android/app/google-services.json` and `frontend/android/app/src/misbar2/google-services.json`. Do not substitute service-account credentials.
- Live backend secrets for Firebase Admin, Google Cloud Vision, Sightengine, and Claude are supplied by the authorized server environment.
- Dish and label model weights are supplied by the pinned private runtime image. The source code, model configuration, data identities, and runtime assembly scripts are included here.

The offline Flutter preview and mocked tests do not require live cloud credentials or paid provider calls.

## Clone and backend checks

Read [the student setup guide](docs/STUDENT_SETUP.md) first. On Windows, preserve the approved dataset bytes by disabling automatic line-ending conversion for this clone:

```sh
# Linux/macOS
git clone https://github.com/hetaf234/2026-GP1-1.git

# Windows PowerShell
git clone --config core.autocrlf=false https://github.com/hetaf234/2026-GP1-1.git
```

Enter the cloned repository. Use Linux/WSL for the complete backend suite:

```sh
cd 2026-GP1-1
```

```sh
# Linux/WSL
python3.14 -m venv .venv
. .venv/bin/activate
```

Install and run the credential-free checks in the Linux/WSL environment (Bash is needed for preparation validation):

```sh
python -m pip install --extra-index-url https://download.pytorch.org/whl/cpu -r deployment/test-requirements.txt -c deployment/requirements.lock.txt
python deployment/validate_data.py
python deployment/secret_scan.py
python deployment/validate_preparation.py
python deployment/run_checks.py --backend
```

`deployment/run_checks.py` runs mocked backend and deployment tests; it does not start the analysis server. Its strict socket guard conflicts with Python's local event-loop socket on Windows; use WSL/Linux for the complete backend suite. The historical metadata-migration helper also uses Unix-specific filesystem operations. In a Windows checkout, use a short path for the Python environment to avoid long-path installation errors with PyTorch.

For model-enabled container preparation and verification, see [deployment/README.md](deployment/README.md). This requires access to the approved private base image. Live analysis additionally requires the team's authorized server credentials and service access.

## Flutter checks and execution

```sh
cd frontend
flutter pub get
flutter analyze --no-pub
flutter test --no-pub
```

For a credential-free UI check, run the offline preview:

```sh
flutter run --target lib/main_dish_preview.dart --dart-define=MISBAR_DISH_PREVIEW=true --dart-define=MISBAR_API_BASE_URL=https://misbar-ui.invalid
```

For the Firebase-connected Android Emulator workflow, add the approved Firebase client file, start the authorized Cloud Run proxy, and use the exact command in [frontend/README.md](frontend/README.md). The emulator address `10.0.2.2` reaches the development computer; it is not a production API address.

## Architecture and release process

`Flutter → Firebase ID token → FastAPI → Firestore saved allergies → dish or label pipeline → personalized result`.

The planned backend path is reviewed feature PR → protected main → GitHub orchestration → Cloud Build tests/build/model checks → private Artifact Registry → testing service image update. This repository defines no second independent Cloud Build trigger. Android build, signing/upload, and tester delivery use separate jobs. All three workflow templates are disabled. Firebase-connected build inputs and publishing guards require review before activation. See [CI/CD](docs/CI_CD.md), [signing/distribution](docs/APP_DISTRIBUTION.md), and [wireless connectivity](docs/BACKEND_CONNECTIVITY.md).

## Contribution history

Every team member should make reviewed commits from their own GitHub account on a feature branch and open a pull request. Do not rewrite author identities or create artificial history. See [the collaboration guide](docs/COLLABORATION.md) for the team workflow.

The team list above identifies the project authors; it does not by itself demonstrate each member's contribution in Git history. Review the repository's commits and pull requests when checking the contribution-history requirement.

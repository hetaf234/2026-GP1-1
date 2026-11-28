# Backend

The Python FastAPI backend verifies Firebase ID tokens, reads saved allergies from Firestore, analyzes images or label text, and returns personalized allergen results.

## Contents

- `label_api/`: profiles, allergies, OCR, ingredient extraction, and label analysis.
- `dish_pipeline/`: dish classification, OOD detection, and ingredient analysis.

The unified entry point is `deployment/serve.py` at the repository root. `deployment/gateway.py` connects both analysis workflows and exposes `/ready`. Large model weights and required human-review records come from the private runtime image.

## Setup and tests

Follow [the setup guide](../docs/STUDENT_SETUP.md). From the repository root in Linux/WSL, with the backend test dependencies installed:

```sh
python deployment/validate_data.py
python deployment/run_checks.py --backend
```

Tests use mocks. The combined runner and historical migration helper have Windows limitations.

## Execution

Use [the runtime guide](../deployment/README.md) to assemble the existing `/opt/misbar` layout. Live operation requires the private model image, credentials, human-review records, and external service access. Running `label_api/main.py` alone does not start the unified dish/label gateway.

## API

Public application routes are `GET /`, `GET /health`, `GET /ready`, and `GET /allergens`. IAM-private Cloud Run still requires invocation access.

Firebase-authenticated routes cover `/users/me`, `/users/profile`, `/users/me/allergies`, `/scan/image`, `/scan/text`, and `/scan/dish`. Image scan endpoints support JSON and SSE progress responses. Refer to the route definitions for exact methods and request schemas.

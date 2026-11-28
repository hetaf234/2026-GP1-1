# Label analysis and user services

This FastAPI service manages profiles and saved allergies, and analyzes packaged-food labels.

## Contents

- `main.py`: API routes.
- `app/`: authentication, request/response models, and services.
- `allergen_matching_dataset_reviewed_rtl.csv`: ingredient-to-allergen matching data.
- `test_*.py`: mocked regression tests.
- `user_metadata_migration.py`: historical migration utility; not part of normal startup.

## Analysis flow

For label images, Sightengine checks quality, Google Cloud Vision extracts text, and the OpenFoodFacts model identifies the ingredient section. The service matches ingredients against the CSV and the authenticated user's saved allergies.

`app/constants.py` selects local model weights when available, otherwise the Hugging Face model ID. The server image supplies local weights. Credentials and model weights are not included in this directory.

## Setup and tests

Install dependencies using [the setup guide](../../docs/STUDENT_SETUP.md), then run from the repository root in Linux/WSL:

```sh
python deployment/run_checks.py --backend
```

The unified backend is started through `deployment/serve.py`; see [the runtime guide](../../deployment/README.md). Do not run the migration utility as a setup step or test it against live user data.

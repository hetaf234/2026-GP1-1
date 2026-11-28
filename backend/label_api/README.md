# Label API, profiles and allergy services

## Purpose

Define authenticated profile/allergy operations and packaged-label scanning.

## Contents

`app/` holds authentication, request/response models, safe logging/errors, and services. `main.py` defines routes. The `test_*.py` files contain mocked regression tests. `allergen_matching_dataset_reviewed_rtl.csv` stays at its original relative path. `user_metadata_migration.py` is a retained historical migration helper and is not part of routine startup or the runtime overlay.

## Important Files

`app/services/label_progress_service.py` tracks actual label milestones. `app/services/ingredient_service.py` loads the pinned local label model. `app/services/ocr_service.py` performs OCR when an authorized real request is made. `app/services/user_metadata_service.py` preserves valid existing role/language values.

## How It Works

The existing main app is included by deployment/gateway.py so both scan families share token verification and authoritative saved allergies.

The label-image path checks quality through Sightengine, extracts text through Google Cloud Vision, identifies the ingredient section with the OpenFoodFacts token-classification model, and matches against the CSV and saved user allergies. `app/constants.py` uses a configured local model when present and otherwise selects the Hugging Face model ID; the approved server image supplies local weights. No model weights are tracked here. `deployment/fetch_label_model.py` and `deployment/materialize_label_model.py` retain model preparation tooling.

## When to Modify

Edit the relevant service plus unit tests. Update the CSV only through a separately reviewed data change. The two approved JSON files live under data and concern dish ingredients/display names, not this CSV.

## Dependencies

FastAPI, Firebase Admin, Vision, transformers and provider dependencies from the deployment lockfile.

## Important Notes

Do not rerun user migrations, modify auth settings or invent role values in clients. Tests must use fixtures, never production accounts or paid image analysis.

## Setup and tests

Follow [the developer setup guide](../../docs/STUDENT_SETUP.md) from the repository root. Use `python deployment/run_checks.py --backend` in Linux/WSL after installing the constrained test requirements. The historical migration tests use Unix-specific filesystem behavior; do not treat Windows failures there as evidence that live migration is safe to run.

# FastAPI backend and dish pipeline

## Purpose

Keep the approved API and inference code together without changing runtime imports or model behavior.

## Contents

`label_api/` contains main.py, app modules, the label matching CSV, unit tests and tested migration helpers. `dish_pipeline/` contains dish Python source, immutable model configuration, class mapping, inference helpers and prompts. Model binaries and private human-review records are inherited from the approved private base image.

## Important Files

`label_api/app/auth.py` verifies Firebase tokens. `user_metadata_service.py` supplies missing en/member metadata through trusted backend operations. `user_allergen_service.py` loads saved allergies. `label_progress_service.py` and `dish_progress_service.py` supply progress facts. `dish_pipeline/src/dish_identifier/pipeline.py` preserves the approved dish stages.

## How It Works

deployment/prepare_runtime.py copies explicit approved source paths into the original `/opt/misbar/labels`, `/opt/misbar/dish` and `/opt/misbar/deployment` layout. deployment/serve.py runs one worker. gateway.py loads models and exposes /ready. Firebase Admin SDK is server-only; direct client writes remain denied by the existing Firestore rules.

## When to Modify

Edit API/service code and tests for backend changes. Model weights, thresholds, class identities, normalization, and human-review authority require a reviewed model/data change. The migration helper is historical tooling; its execution against live data is not part of setup, CI, or startup. This source review does not establish whether a migration has completed on a live database.

## Dependencies

Pinned Python packages in deployment/requirements.lock.txt; frozen dish/label models in the pinned private image; Vision OCR, Sightengine, Claude, Firebase Authentication and Firestore. Runtime secrets remain mounted/injected by the existing Cloud Run service.

## Important Notes

The unit runner denies external networking and uses synthetic users, fixture responses, and temporary files. Use Linux/WSL for the complete suite; its socket guard and the migration helper have Windows limitations. Live provider calls and Firestore operations are not part of these mocked tests. Preserve LF checkout bytes for the approved hashes.

## Existing routes

The routes below are defined by `label_api/main.py` and the gateway/dish router. Generated FastAPI documentation routes are additional framework routes.

| Method | Path | Purpose | Firebase ID token |
|---|---|---|---|
| GET | `/` | API information | No |
| GET | `/health` | Label component status | No |
| GET | `/ready` | Gateway startup/model readiness | No |
| GET | `/allergens` | Supported allergen categories | No |
| GET | `/users/me` | Current profile | Required |
| POST | `/users/profile` | Create/update own profile | Required |
| GET | `/users/me/allergies` | Read saved allergies | Required |
| PUT | `/users/me/allergies` | Save allergies | Required |
| POST | `/scan/image` | Analyze a label image | Required |
| POST | `/scan/text` | Analyze supplied label text | Required |
| POST | `/scan/dish` | Analyze a prepared dish image | Required |

The token column describes application authentication. IAM-private Cloud Run adds a separate invocation requirement, including for routes without a Firebase token. `/scan/image` and `/scan/dish` support JSON and requested SSE responses. Label milestones are Image Received, Extracting Text, Identifying Ingredients, and Checking Allergens.

```sh
python deployment/run_checks.py --backend
python deployment/validate_data.py
python deployment/prepare_runtime.py
```

These commands run from the repository root. They do not initialize a live service, provision resources or submit images.

## Model-enabled execution

Use [the runtime guide](../deployment/README.md) to assemble the existing `/opt/misbar` layout. `deployment/serve.py` starts the unified gateway in the configured runtime with one Uvicorn worker. Running `label_api/main.py` alone is not the unified dish/label gateway. Live operation needs the private models, human-review registry, service credentials, and authorized external APIs. The application frontend normally reaches the team's existing backend through the documented proxy; see [the setup guide](../docs/STUDENT_SETUP.md).

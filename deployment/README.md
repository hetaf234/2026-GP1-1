# Container preparation and controlled release plans

## Purpose

Reproduce the approved backend layout and prepare guarded cloud/mobile automation.

## Contents

Approved runtime Python modules remain here for unchanged imports. source-map.json defines explicit runtime overlays; approved-runtime.json preserves file identities. policy.json holds disabled activation flags and target identities. cloudbuild.build-only.yaml builds/tests/pushes only; it never deploys. iam-plan.json and distribution-plan.json are plans, not applied resources. tools contains the pinned emulator CLI dependency lock.

## Important Files

prepare_runtime.py generates .local/runtime-context. runtime_smoke.py verifies bundle integrity and loads both real local CPU models without an image or provider request. build_cloud.py submits a build only after approval. deploy_backend.py updates only the existing testing service. check_apk.py/sign_apk.py verify and preserve the existing Android identity. firebase_distribution.py separates upload from tester assignment.

## How It Works

The Docker overlay uses the private base pinned by digest, which must include model weights and human-review records. The checked-in Cloud Build recipe does not install packages or download model weights during the build. The disabled GitHub template proposes orchestration through Cloud Build; no second trigger is defined here. The deployer checks runtime configuration and IAM before and after an authorized image update.

## When to Modify

Change source-map only when runtime files genuinely change. Review policy, base digest, runtime manifests, IAM and workflow templates as security-sensitive changes. Do not activate, submit builds, upload APKs or grant permissions during this preparation phase.

## Dependencies

Docker with Linux AMD64 support, access to the private Artifact Registry base, and the Python dependencies installed as described in [the setup guide](../docs/STUDENT_SETUP.md). Future cloud submission also needs Google Cloud CLI, an existing approved source bucket, and suitable build/orchestrator identities. Android publication additionally needs the approved signing key, verified wireless connectivity, Firebase client build files, and a configured App Distribution app/group.

## Important Notes

allow_backend_deployment, allow_android_distribution, mobile_connectivity_verified and allow_tester_delivery are false. Scripts fail closed before cloud writes. Stable service targeting is rejected. Never put runtime credentials or the signing keystore in Git. Read docs/CI_CD.md and docs/APP_DISTRIBUTION.md before activation.

## Local container verification

Run from the repository root in a Linux/WSL shell with Docker available. Preserve LF checkout bytes: preparation verifies byte-level hashes of protected source and data. Pull/authentication access to the pinned private base must already be configured.

```sh
python deployment/prepare_runtime.py
docker build --platform=linux/amd64 --network=none -t misbar-local:review .local/runtime-context
cat deployment/runtime_smoke.py | docker run --rm -i --network=none --read-only --cpus=4 --memory=8g --tmpfs /tmp --entrypoint python misbar-local:review -B -
```

Base identity and model dependencies are in policy.json and approved-runtime.json. This local workflow requires existing private-base read access, but no provider credentials. No command above pushes or deploys.

## Runtime configuration

The checked-in deployment guard expects 4 vCPU, 8 GiB, concurrency 1, min 0/max 1 instances, a 600-second request timeout, private invocation, and a `/ready` startup probe. `serve.py` runs one worker. These are source-defined expectations, not a fresh inspection of the live service. Runtime secrets must be provided by authorized mounts/environment; the CI builder does not need provider secrets for model loading. Keep the previous revision and inspect the deployment receipt before an authorized rollback.

## Server entry point and configuration

Within the assembled Linux runtime, the unified server entry point is:

```sh
cd /opt/misbar
python -m deployment.serve
```

This is an in-container command, not a command to run from an unconfigured source clone. The private base and approved runtime supply models, registry files, and server configuration. `deployment/gateway.py` defaults to the paths below:

| Setting | Purpose/default |
|---|---|
| `MISBAR_DISH_ROOT` | Dish runtime root, `/opt/misbar/dish` |
| `MISBAR_LABEL_ROOT` | Label runtime root, `/opt/misbar/labels` |
| `MISBAR_LABEL_MODEL_DIR` | Optional local label-model directory; otherwise uses the model-selection logic in `backend/label_api/app/constants.py` |
| `MISBAR_CREDENTIALS_DIR` | Optional label credential directory; defaults to `credentials` under the label root |
| `MISBAR_FIREBASE_CREDENTIALS` | Firebase Admin credential file override |
| `MISBAR_VISION_CREDENTIALS` | Vision credential file override |
| `MISBAR_SIGHTENGINE_CREDENTIALS` | Sightengine credential file override |
| `ANTHROPIC_API_KEY` | Claude credential override; otherwise the dish credential loader checks the configured runtime files |
| `PORT` | Unified HTTP port; default `8080` |

Do not print or commit credential values. A successful `runtime_smoke.py` run verifies local model loading and bundle integrity only. It does not start the live gateway or establish provider connectivity. The optional `benchmark_models.py` is a Unix-oriented synthetic CPU smoke/latency diagnostic for a prepared runtime, not a reproduction of food-recognition accuracy results.

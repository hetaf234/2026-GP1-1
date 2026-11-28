# Backend runtime and deployment tools

This directory assembles the backend's existing server layout, validates its inputs, and contains optional build/deployment scripts.

## Main files

| File | Purpose |
|---|---|
| `serve.py` / `gateway.py` | Start the unified FastAPI backend and initialize models |
| `source-map.json` | Map repository files to their runtime locations |
| `approved-runtime.json` | Record base runtime asset identities |
| `prepare_runtime.py` | Create `.local/runtime-context` and its Dockerfile |
| `validate_data.py` / `run_checks.py` | Check data and run mocked tests |
| `runtime_smoke.py` | Load both models without real images or provider calls |
| `policy.json` | Runtime targets and disabled release flags |

The remaining scripts support model preparation, image builds, APK checks, signing, and distribution. Their presence does not mean those processes are active.

## Build and check the container

Use Linux/WSL, Python 3.14, and Docker with Linux AMD64 support. From the repository root, install the Python dependencies with `python -m pip install --extra-index-url https://download.pytorch.org/whl/cpu -r deployment/test-requirements.txt -c deployment/requirements.lock.txt`. Access to the private base image pinned in `policy.json` is required. Preserve LF checkout bytes for the input hashes.

From the repository root:

```sh
python deployment/prepare_runtime.py
docker build --platform=linux/amd64 --network=none -t misbar-local:review .local/runtime-context
cat deployment/runtime_smoke.py | docker run --rm -i --network=none --read-only --cpus=4 --memory=8g --tmpfs /tmp --entrypoint python misbar-local:review -B -
```

The base image supplies model weights and required human-review records. These commands check runtime assembly and local model loading; they do not deploy a service or establish live API connectivity.

## Server execution

Inside the configured container:

```sh
cd /opt/misbar
python -m deployment.serve
```

The server uses one worker and port `8080` by default. `MISBAR_DISH_ROOT` and `MISBAR_LABEL_ROOT` default to `/opt/misbar/dish` and `/opt/misbar/labels`. The label model and credential-file overrides are defined in `backend/label_api/app/constants.py`; Claude supports `ANTHROPIC_API_KEY`.

Live operation needs Firebase Admin, Vision, Sightengine, and Claude credentials, supplied through the server environment or mounts. Do not place these credentials in Git.

## Release status

Deployment and APK distribution flags are false in `policy.json`; workflow templates are disabled. The publishing guard requires private repository visibility, and Android jobs still need Firebase client inputs. Resolve these before activation.

For running the application through the existing cloud backend, use the [main README](../README.md#run-the-application).

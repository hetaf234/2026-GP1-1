# Project readiness

Repository status reviewed on 28 November 2026.

## Available source

The repository contains the Flutter application, FastAPI services, dish inference source/configuration, reference data, tests, runtime assembly tools, and setup guides. `main` is the current version.

## Required external resources

A source clone does not include the Firebase Android client files, server credentials, large model weights, or mandatory human-review records. Follow [developer setup](STUDENT_SETUP.md) and [runtime assembly](../deployment/README.md) to obtain/configure the required resources.

## Validation

The earlier local review checked Python syntax, JSON/XML/YAML, local documentation links, and secret patterns. Direct Windows runs passed 111 non-migration backend tests and 46 deployment tests. Of the 23 migration tests, 16 encountered Unix-specific filesystem operations on Windows.

Use Linux/WSL for the complete backend runner. Preserve LF line endings for byte-level hashes. Flutter, Firestore emulator, and private-image model-loading checks need their separate tooling/resources and were not rerun in that earlier review. Mock tests do not establish live analysis accuracy or connectivity.

## Current limitations

- GitHub workflow templates and release flags are disabled.
- The publishing guard requires private repository visibility.
- Android build templates do not supply the ignored Firebase client files.
- A wireless distribution API URL is not configured in `deployment/policy.json`.

Repository visibility and committee access must be confirmed in GitHub. These source files do not verify live cloud settings. See [CI/CD](CI_CD.md) and [backend connectivity](BACKEND_CONNECTIVITY.md) before activating new infrastructure.

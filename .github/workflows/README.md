# Automation templates

These templates are disabled and do not run on GitHub.

| File | Intended purpose |
|---|---|
| `ci.yml.disabled` | Analyze code, run tests, and build an Android compatibility APK |
| `backend-deploy.yml.disabled` | Build the backend image and update the testing service |
| `android-distribution.yml.disabled` | Build, sign, upload, and distribute an APK in separate jobs |

## Before activation

The Firebase-connected Android jobs need local `google-services.json` files that the current templates do not provide. The publishing guard also requires a private repository, so it cannot publish from a public repository as written.

Activation requires working build inputs, cloud permissions, and the flags in `deployment/policy.json`. Merely renaming a template does not complete its setup. See [CI/CD](../../docs/CI_CD.md) and [APK distribution](../../docs/APP_DISTRIBUTION.md).

# CI/CD plan

The GitHub workflow templates are disabled. This page describes their intended behavior after setup, not a running automation service.

## Planned workflow

1. Test the relevant backend or Flutter changes.
2. Assemble the backend overlay using `deployment/source-map.json`.
3. Build a Linux AMD64 image from the digest-pinned private base.
4. Load both models in a no-network container.
5. Publish the image and update only the configured testing service.

The Cloud Build recipe is `deployment/cloudbuild.build-only.yaml`. It does not deploy by itself. `deployment/deploy_backend.py` performs a separate guarded image update. The stable service is not a permitted target.

## Requirements before activation

- Resolve the private-visibility requirement in the publishing guard if using a public repository.
- Configure cloud identities, narrowly scoped permissions, source storage, and protected deployment settings.
- Provide the ignored Firebase Android client files for Firebase-connected build jobs.
- Review the flags in `deployment/policy.json` and the variables used by each template.

The scripts also check repository identity, main-branch publication, and review conditions. Editing this documentation does not change those checks or remote settings.

## Runtime contract

The deployer expects private invocation, 4 vCPU, 8 GiB memory, concurrency 1, min 0/max 1 instances, a 600-second timeout, and a `/ready` startup probe. It compares service configuration and IAM around the image update. Runtime provider secrets are not needed by the model-loading build check.

## Rollback and costs

After a successful update, inspect `.local/deployment-receipt/rollback.txt` for the recorded previous revision. If post-checks fail before a rollback file is written, inspect the pre-update record and actual service state before acting.

Cloud builds, storage, and service execution can incur charges. Confirm the required permissions and current usage budget before enabling automation. See [runtime assembly](../deployment/README.md) for local checks.

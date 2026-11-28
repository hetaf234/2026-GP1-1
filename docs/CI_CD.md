# Backend CI/CD plan — inactive

## Current state and design

This page describes the checked-in automation plan, not a live deployment audit. The templates end in `.yml.disabled`, and release flags in `deployment/policy.json` are false. Infrastructure permissions, triggers, and protected environments must be checked before activation. The publishing guard/WIF proposal still requires private visibility and cannot publish from this public repository as written; see [PUBLIC_REPOSITORY_REVIEW.md](PUBLIC_REPOSITORY_REVIEW.md).

After activation, the proposed GitHub Actions workflow would submit a build to Google Cloud Build. The repository does not define a second independent repository trigger. The CI template tests PRs and main with path detection and an aggregate Misbar CI check. The backend template filters backend/data/deployment paths; documentation-only changes do not select it. Android distribution uses a separate template. None currently runs as a GitHub workflow.

## Reproducible model strategy

`deployment/policy.json` pins the private AMD64 runtime base by digest. That base must supply model binaries and required human-review records. `deployment/approved-runtime.json` records base asset identities; `deployment/source-map.json` maps current source/data into the existing `/opt/misbar` layout. `deployment/prepare_runtime.py` verifies protected frozen inputs, updates mapped file identities in the generated manifest, and creates an overlay under `.local/runtime-context`. Current source/data hashes can legitimately differ from base entries; the generated manifest records the overlay bytes.

Cloud Build's steps prepare temporary writable output, run credential-free unit/contract checks, create the explicit overlay, build AMD64 without networking during Docker RUN, and load both models in a no-network container. Only a successful build pushes its declared image. GitHub reads that build's immutable digest and invokes the testing-service image updater. Model/registry/configuration hashes are verified. Keep the private base digest and its identifying registry tag retained; do not enable cleanup that removes the required base or rollback image. No model retraining/download is part of this pipeline.

## Authentication and narrow permissions

Use separate backend orchestrator, Cloud Build builder and Android distributor identities. iam-plan.json is a reviewable proposal, not a provisioning script. WIF conditions bind numeric owner ID 184541228 and repository ID 1441817440, private visibility, main push and the exact corresponding workflow ref. No stored service-account JSON key is used. [Google WIF deployment pipeline guidance](https://docs.cloud.google.com/iam/docs/workload-identity-federation-with-deployment-pipelines).

The builder can read/write only the model Artifact Registry repository, read its dedicated staging bucket and write build logs. It does not receive runtime provider secrets or Firestore privileges. The orchestrator can submit builds using the chosen builder identity, upload/read its dedicated source bucket, update only the existing testing service and act as only the existing runtime identity. Source bucket metadata read is needed for the explicit existence check. Never grant Owner/Editor, project-wide secret access or stable-service write privileges. Dedicated identity provisioning, API activation, bucket creation and each scoped IAM binding require separate owner approval; do not run a bulk setup without review.

## Required non-secret GitHub settings after approval

- MISBAR_BACKEND_DEPLOY_ENABLED, initially absent/false.
- MISBAR_BACKEND_WIF_PROVIDER: the approved provider resource name.
- MISBAR_BACKEND_ORCHESTRATOR: dedicated orchestrator SA email.
- MISBAR_CLOUD_BUILD_ACCOUNT: dedicated builder SA email.
- MISBAR_BUILD_SOURCE_BUCKET: an explicitly approved existing bucket name.
- Protected environment `misbar-test`, with a reviewer distinct from the author.

The policy file also requires allow_backend_deployment=true through a reviewed owner-approved change. Do not add provider secret values to GitHub variables. The source archive uses .gcloudignore, excludes credential files, and includes only two frontend contract inputs required by backend regressions. The Docker build context is an explicit source allowlist and never includes GitHub ADC credentials.

## Branch and failure controls

As currently implemented, a publishing run must be main in the intended private repository, main must report protected, and the commit must correspond to a merged same-repository PR with a current-head approval. The private check conflicts with the owner's Public requirement and deliberately remains unchanged in this documentation-only review. A future approved implementation must retain numeric repository/owner identity, exact workflow/main/event conditions, current-head review and protected environment controls while safely supporting Public. Unreviewed direct pushes and feature branches must continue to fail before cloud identity is requested. Branch protection must independently enforce required reviews/checks; the guard is additional protection, not a replacement for administration settings.

The deployer uses services update with image only. It checks target identity, private IAM, 4 vCPU/8 GiB, concurrency 1, min 0/max 1, timeout 600 and /ready startup probe. It compares resources/environment/volumes/service account and IAM afterwards and retains the previous revision/rollback receipt. It never creates a service, changes IAM/secrets, deploys rules or targets the stable service. A build/test/guard failure stops publication. A failed post-check stops and requires review; no additional automatic deployment or paid scan is attempted. Do not retry image-analysis calls as a deployment check.

## Activation and rollback

The Firebase-connected Android compatibility build in the test template currently lacks a mechanism to provide the ignored `google-services.json` inputs. Configure those approved build inputs before activating that job. This is separate from the private-visibility blocker affecting privileged publishing.

The source is already published. Before any automation activation, review public-repository guard changes, protection settings, infrastructure/IAM, and the testing-service deployment procedure. Then review the variables, flags, and protected environments before renaming a selected template. Documentation updates do not activate these steps.

For an authorized rollback, use the actual previous revision recorded by `deployment/deploy_backend.py` in `.local/deployment-receipt/rollback.txt` after a successful update. It changes traffic on the testing service only. If deployment or post-checks fail before this receipt exists, inspect the retained pre-update record and actual revision before choosing a rollback. Do not use a hard-coded historical revision as the current rollback target. The stable service `misbar-models-dataset-candidate` is rejected as a deployment target.

## Costs

Editing and publishing this source does not provision cloud resources. The Cloud Build recipe selects `E2_HIGHCPU_8`; future builds, image storage, staging storage, and service execution require a separately reviewed usage budget. Confirm current runner limits, cloud pricing, and available protection settings before activation. This source review did not submit builds or perform paid provider analysis.

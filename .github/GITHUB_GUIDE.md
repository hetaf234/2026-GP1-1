# GitHub collaboration metadata

For the project overview and launch instructions, see the [main README](../README.md).

## Purpose

Prepare review guidance and inactive workflow templates for this repository only.

## Contents

`workflows/` contains ci.yml.disabled, backend-deploy.yml.disabled and android-distribution.yml.disabled. PULL_REQUEST_TEMPLATE.md requests test evidence and scope/rollback notes.

## Important Files

The CI result job is named Misbar CI. Cloud and mobile templates use dedicated protected environments and short-lived WIF credentials after separate activation.

## How It Works

Files ending in .yml.disabled are not GitHub workflows. The owner must explicitly review and rename selected templates only after all corresponding gates are satisfied.

## When to Modify

Edit templates and PR guidance in reviewed changes. Repository access, branch protection, and workflow activation are separate administrative decisions; editing this directory does not apply them.

## Dependencies

The existing hetaf234/2026-GP1-1 repository, future branch protection and approvals, and action versions pinned in deployment/action-pins.json.

## Important Notes

The workflow templates are intentionally disabled and do not run on GitHub. Activating CI, backend deployment, Android distribution, repository protection, or cloud identity requires a separate reviewed team decision. Documentation-only changes must not trigger deployment.

Before enabling a Firebase-connected Android build job, arrange the approved local client configuration through a reviewed build-input mechanism. The files are ignored by Git and the current templates do not provision them. Publishing jobs also retain the private-visibility blocker described in [the repository review](../docs/PUBLIC_REPOSITORY_REVIEW.md).


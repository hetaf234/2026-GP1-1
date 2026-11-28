# Misbar team documentation

## Purpose

Provide implementation-matched setup, collaboration and release guidance.

## Contents

- [STUDENT_SETUP.md](STUDENT_SETUP.md): prerequisites, clone, checks, Firebase setup, and emulator execution.
- [COLLABORATION.md](COLLABORATION.md): actual branches, contribution-history status, and team review workflow.
- [CI_CD.md](CI_CD.md): disabled build/deploy design and activation blockers.
- [APP_DISTRIBUTION.md](APP_DISTRIBUTION.md): recorded signing identity and proposed tester distribution.
- [BACKEND_CONNECTIVITY.md](BACKEND_CONNECTIVITY.md): development proxy/ADB paths and proposed wireless access.
- [PREPARATION_STATUS.md](PREPARATION_STATUS.md): repository readiness, validation limits, and outstanding work.
- [PUBLIC_REPOSITORY_REVIEW.md](PUBLIC_REPOSITORY_REVIEW.md): publication boundaries and external runtime dependencies.
- [GitHub guide](../.github/GITHUB_GUIDE.md): pull-request guidance and disabled workflow metadata.

## Important Files

Start with `STUDENT_SETUP.md` for development and `PREPARATION_STATUS.md` for readiness. Review `BACKEND_CONNECTIVITY.md` before a device demonstration and `CI_CD.md` before enabling automation.

## How It Works

Folder READMEs describe actual checked-in code. Release documents distinguish local preparation from remote activation.

## When to Modify

Update documentation in the same reviewed change as implementation. Do not document proposed endpoints, groups or IAM as existing resources.

## Dependencies

Current source/configuration and the linked official vendor references.

## Important Notes

No private user emails, account backups, service-account keys, local machine files or sensitive logs belong in documentation.

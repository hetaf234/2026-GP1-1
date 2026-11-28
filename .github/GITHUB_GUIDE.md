# GitHub files

This directory contains a pull-request template and optional automation templates. It is not used by the running application.

## Contents

- `PULL_REQUEST_TEMPLATE.md`: a short form for describing a proposed change and its checks.
- `workflows/`: templates for tests, backend deployment, and APK distribution.

All workflow templates end in `.yml.disabled`, so GitHub does not run them. Their configuration needs review before activation. See [the workflow guide](workflows/README.md).

For project setup and execution, start with the [main README](../README.md).


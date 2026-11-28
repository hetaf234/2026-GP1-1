# Project readiness status

Status reviewed on 28 November 2026. This page records repository readiness and remaining dependencies; it is not a live cloud-status monitor.

## Available in the repository

- Flutter Android source, native capture integration, and mocked widget/unit tests.
- FastAPI profile, allergy, label-analysis, and dish-analysis integration source.
- Dish inference source, prompts, schemas, class metadata, and frozen configuration.
- Dish reference data, the label matching CSV, and approved SHA-256 identities.
- Explicit runtime source mapping preserving `/opt/misbar/labels`, `/opt/misbar/dish`, and `/opt/misbar/deployment`.
- Setup, collaboration, connectivity, security, and release documentation.
- Three disabled GitHub Actions templates, model-loading checks, release guards, and proposed IAM/distribution settings.

The project is already published on `main`. Earlier integration and error-screen branches remain available. Their changes are represented in `main`; see [COLLABORATION.md](COLLABORATION.md).

## Local validation and limits

The source review found valid Python syntax, JSON, XML, YAML, and local documentation links. The current-source secret scan and a scan of reachable Git-history blobs found no matches for the private-key and token patterns checked. Historical Firebase Android client configurations remain in Git history; these are client configuration, not Firebase Admin credentials. Pattern scans do not guarantee that every possible secret is absent.

On Windows, 111 non-migration backend tests and 46 deployment tests passed when run directly. The backend suite has 23 additional migration tests; 16 fail on Windows at a Unix-specific directory operation. The combined runner also blocks a local socket used by Windows event loops. Automatic line-ending conversion changes byte-level dataset hashes; new Windows clones should preserve LF bytes as described in [STUDENT_SETUP.md](STUDENT_SETUP.md).

Flutter analysis/widget tests, the Firestore emulator suite, and private-image model-loading checks were not rerun during this review. Their tooling and authorized runtime assets are required for those checks. No real images or paid scan providers were used during this review.

## External configuration required

- Approved Firebase Android client files at the locations in [../frontend/README.md](../frontend/README.md); the current tree excludes them.
- Authorized private Artifact Registry access for the model-enabled base image, weights, and human-review registry.
- Authorized Firebase Admin, Vision, Sightengine, and Claude configuration for live analysis.
- Cloud Run invocation access for the documented development proxy.

Source publication grants none of these permissions automatically.

## Remaining submission work

All four students are named in the README, but the reviewed `main` history shows author identities for Hetaf and Bodur only. Real contributions from Joud and Deyma still need to be demonstrated in Git history. Preserve existing history and correct author identities.

Confirm the supervisor and committee can access the repository. For a live demonstration, arrange authorized backend access and the approved Firebase client files. A source clone alone cannot perform model-enabled analysis.

## Automation and distribution

All checked-in release flags remain false, all workflow files end in `.yml.disabled`, and no wireless mobile API URL is configured in `deployment/policy.json`. The publishing guard and WIF proposal still require private repository visibility, which conflicts with this public repository. Resolve this in a separate implementation before activating automation.

Firebase-connected Android jobs also need a reviewed mechanism to supply the ignored client configuration; the current templates do not provision it.

The repository review and documentation updates did not deploy a service, change Firebase data/rules, grant IAM, create cloud resources, sign/upload an APK, or invite testers. Existing cloud deployments and current permissions were not re-audited. [CI_CD.md](CI_CD.md), [APP_DISTRIBUTION.md](APP_DISTRIBUTION.md), and [BACKEND_CONNECTIVITY.md](BACKEND_CONNECTIVITY.md) describe remaining work.

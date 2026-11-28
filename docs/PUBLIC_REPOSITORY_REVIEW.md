# Repository access and runtime assets

The project source must be accessible to the supervisor and examination committee. Confirm current visibility and access in GitHub settings; a local checkout does not establish who can access the remote repository.

## Files outside Git

- Firebase Android client configuration is supplied locally at the paths in [the frontend guide](../frontend/README.md).
- Model weights and mandatory human-review records come from the private runtime image.
- Backend credentials, signing keys, user records, and generated build outputs stay outside Git.

Earlier Firebase Android client configurations remain in Git history. These client files do not provide Firebase Admin access. Current client-key restrictions, Firestore rules, and cloud permissions need separate verification.

## Checks before publication

Run `python deployment/secret_scan.py` from the repository root. Review any findings without copying secret values into logs. Pattern scanning does not detect every possible secret; check newly added files and generated outputs as well.

## Automation limitations

The current `deployment/guard_reviewed_main.py` and WIF proposal in `deployment/iam-plan.json` require private visibility. Publishing automation therefore cannot operate from a public repository as written. Keep workflows disabled until the configuration is reviewed.

Firebase-connected Android jobs also need a mechanism to provide the ignored client files. Source publication does not deploy the backend, distribute an APK, or grant cloud access. See [CI/CD](CI_CD.md) and [APK distribution](APP_DISTRIBUTION.md).

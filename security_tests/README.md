# Firestore Rules tests

These tests check the repository's `firestore.rules` using synthetic users in the local Firestore emulator. They cover own-profile reads, cross-user access, direct writes, and forged admin claims.

## Run

Install JDK 21, Node.js 24/npm, and the backend test dependencies. From the repository root in a Linux/WSL shell with the Python environment active:

```sh
npm ci --prefix deployment/tools --ignore-scripts --no-audit --no-fund
deployment/tools/node_modules/.bin/firebase emulators:exec --only firestore --project demo-misbar-metadata 'python -m unittest discover -s security_tests -p "*_test.py"'
```

The CLI supplies `FIRESTORE_EMULATOR_HOST`. Tests refuse to run unless it is `127.0.0.1:8810` and use the demo project `demo-misbar-metadata`.

These tests create temporary emulator records. They do not inspect or deploy live Firebase rules and must not be pointed at the real project.

# Android distribution plan

APK distribution is disabled. The app can be developed through the emulator workflow in [developer setup](STUDENT_SETUP.md).

## Application identity

The recorded Firebase project is `misbar-ebea2`, Android app ID is `1:237433634785:android:2b820ecdacd9d581a65ca0`, and package is `com.example.flutter_application_1.misbar2`.

The expected signing certificate SHA-256 in `deployment/policy.json` is:

```text
8874e811d876ef3b978f0c73c653f0c7d55b26db88febcf79560ecfce2add964
```

Verify the actual APK and existing key before distribution. The `misbar2` flavor is debug-only. Keep the package and signing identity compatible with existing installations.

## Planned process

The disabled Android template separates building, signing/upload, and tester access. The version code is the configured base plus the workflow run number. Upload alone does not give testers access.

## Setup still required

- Firebase client files for the Android build.
- Working App Distribution setup and the intended tester group.
- Access to the existing signing key through a configured secret version.
- Cloud identity and the release flags in `deployment/policy.json`.
- Resolution of the private-repository publishing guard.
- A verified wireless API endpoint; the current computer proxy is not a distribution endpoint.

Do not put private keys or tester addresses in Git. The cloud setup has not been verified by this documentation.

## Updates and rollback

Use the same signing identity and a higher version code for compatible updates. To restore earlier behavior, build that source as a new version rather than uninstalling the app, clearing user data, or forcing a downgrade. See [backend connectivity](BACKEND_CONNECTIVITY.md) before distributing a live-analysis build.

# Repository branches

Use `main` for current project source and setup instructions.

| Branch | Status at the 28 November 2026 review |
|---|---|
| `main` | Current source and documentation |
| `fix/consistent-connection-error` | Changes already merged into `main` |
| `prepare/misbar2-local-integration` | Changes represented in `main`, including equivalent commits with different hashes |

Older branches retain earlier files and instructions. Do not use their documentation as the current setup guide.

## Getting updates

In a clean checkout:

```sh
git fetch origin
git switch main
git pull --ff-only
```

Preserve local changes before switching or updating branches. The owner keeps a separate backup from before cleanup; normal project updates do not update that backup.

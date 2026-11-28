# Repository branches

Use `main` for current project source and setup instructions.

| Branch | Purpose |
|---|---|
| `main` | Current source and documentation |
| `fix/consistent-connection-error` | Connection-error development branch, synchronized with `main` |
| `prepare/misbar2-local-integration` | Integration development branch, synchronized with `main` |

The development branches were synchronized on 28 November 2026 to share the current files and setup instructions. Their Git histories retain earlier work and may have different commit hashes. Use `main` as the reference when continuing development; later changes can make branches differ again.

## Getting updates

In a clean checkout:

```sh
git fetch origin
git switch main
git pull --ff-only
```

Preserve local changes before switching or updating branches. The owner keeps a separate backup from before cleanup; normal project updates do not update that backup.

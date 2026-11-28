# Project updates

Use `main` for current project source and setup instructions.


## Getting updates

In a clean checkout:

```sh
git fetch origin
git switch main
git pull --ff-only
```

Preserve local changes before switching or updating branches. The owner keeps a separate backup from before cleanup; normal project updates do not update that backup.

# Team collaboration and Git history

## Repository and branches

The official repository is [hetaf234/2026-GP1-1](https://github.com/hetaf234/2026-GP1-1). Use `main` for the current source and submission documentation.

| Branch | Role |
|---|---|
| `main` | Current project source and documentation |
| `fix/consistent-connection-error` | Earlier connection-error work already merged into `main` |
| `prepare/misbar2-local-integration` | Earlier integration work; its remaining changes have equivalent commits in `main` |

This comparison was checked on 28 November 2026. Older branches retain earlier files and instructions. They should not replace the current `main` tree or automatically restore outdated data.

## Team contributions

The project team is Hetaf Almazroa, Bodur Albarqi, Joud BinFaris, and Deyma Alseghayir. The root README lists their student IDs. Listing names does not establish their contributions in Git history.

At the 28 November 2026 review, commits on `main` had author identities `hetaf234` and `Bodur2005`. Contributions from all four students are not yet demonstrated by that history. Each member should commit real work they perform or jointly author, using their own correct Git identity. GitHub account association also depends on the commit email being associated with the contributor's account. Do not change old authors or manufacture commits.

## Feature workflow

Start with a clean checkout. Use a focused branch for a real change, run the relevant checks, and review the exact staged files. These commands are examples for team members:

```sh
git switch main
git pull --ff-only
git switch -c feature/short-description
# Make the change and run the relevant checks.
git status
git diff
git add <reviewed-source-files>
git diff --cached
git commit -m "Describe the resulting behavior"
git push -u origin feature/short-description
```

Open a pull request against `main`, describe the change and validation, and request review from another member. Confirm each contributor's Git name and email before their commit; use only their real identity. Credentials, generated outputs, model weights, and user records must stay outside commits.

## Access and review settings

Keep the repository accessible to the supervisor and examination committee. Team write access is a separate permission. The owner should confirm the actual team usernames and current access in GitHub settings.

Recommended branch rules include review by someone other than the author, resolution of comments, and restrictions on force pushes and branch deletion. Current administrative settings have not been verified by this source review. All three workflow templates are disabled, so `Misbar CI` is not an active check. Activate and verify test CI before relying on it as a required status check. Cloud publishing has additional blockers in [PUBLIC_REPOSITORY_REVIEW.md](PUBLIC_REPOSITORY_REVIEW.md).

## Receiving changes and conflicts

Fetch and inspect changes before integrating them. Use fast-forward updates where possible. Preserve uncommitted work and coordinate conflicts with the affected file's author. Resolve behavior deliberately, rerun checks, and review the result before committing. Do not force-push `main` or choose dataset hashes without reviewing the data.

## Backup and publication

The owner retains an independent local backup of the source and Git history from before cleanup. It is outside this repository and is not updated during documentation work. Changes are published to the official repository without replacing its history. Publishing source does not deploy Cloud Run, change Firebase settings, or distribute an APK.

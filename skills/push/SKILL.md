---
name: push
description: Commit if needed, sync with the remote, and push the current branch. Asks before pushing to main/master or force-pushing.
disable-model-invocation: true
---

# Push

Extra instructions from the user: $ARGUMENTS

1. **Commit first.** If there are uncommitted changes, follow the `commit` skill, including its branch and check rules.
2. **Fetch.** Run `git fetch --prune`. Always bring the local default branch (`main`/`master`) up to date with the remote, fast-forward only. If it has diverged, report it and leave it alone.
3. **Sync.** If the current branch exists on the remote, rebase onto its remote counterpart. On a conflict, stop and report the conflicting files; do not resolve by dropping either side.
4. **Push.** Set the upstream if the branch has none.
5. **Report** the branch, the remote and the commits pushed.

## Always ask first

- Pushing to `main`/`master`.
- Any force-push. Say what would be overwritten, and use `--force-with-lease`.

An earlier yes does not cover a later push. If there is no remote, say so and stop.

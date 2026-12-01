---
name: push
description: Commit if needed, sync with the remote, and push the current branch. Asks before pushing to a protected branch (the repository's default) or force-pushing.
disable-model-invocation: true
---

# Push

Extra instructions from the user: $ARGUMENTS

First read "Protected branch" in the `commit` skill (`../commit/SKILL.md` from this skill's folder). Its detection and manual overrides apply here.

1. **Commit first.** If there are uncommitted changes, follow the `commit` skill, including its branch and check rules.
2. **Fetch.** Run `git fetch --prune`. Always bring the local source branch (the default branch unless overridden) up to date with the remote, fast-forward only. If it has diverged, report it and leave it alone.
3. **Sync.** If the current branch exists on the remote, rebase onto its remote counterpart. On a conflict, stop and report the conflicting files; do not resolve by dropping either side.
4. **Push.** Set the upstream if the branch has none.
5. **Report** the branch, the remote and the commits pushed.

## Always ask first

- Pushing to a protected branch. The one exception: the user allowed that branch once in this run's instructions.
- Any force-push. Say what would be overwritten, and use `--force-with-lease`.

A force-push is asked about even with an override. An earlier yes does not cover a later push. If there is no remote, say so and stop.

---
name: merge
description: Merge one local branch into another with a merge commit (--no-ff), after updating both from the remote. Asks before merging into a protected branch (the repository's default), stops on conflicts, never pushes.
disable-model-invocation: true
argument-hint: "<source> [into <target>]"
---

# Merge

Branches and extra instructions: $ARGUMENTS

Merge `<source>` into `<target>`; without `into <target>`, the target is the current branch. If no source is given, ask for it.

First read "Protected branch" in the `commit` skill (`../commit/SKILL.md` from this skill's folder). Its detection, "allow once" and "other protected branches" apply here; its "source branch" override does not, because the source here is `<source>`. Naming the target (`into Live`) is not permission to merge into it; only a separate, explicit allowance is (for example "on Live, no need to ask").

1. **Check.** The working tree must be clean. With uncommitted changes, stop and report them; do not commit, stash or discard them. If source and target are the same branch, say so and stop.
2. **Fetch.** If there is a remote, run `git fetch --prune`. Update each of the two branches that has a remote counterpart, fast-forward only: the checked-out one with `git merge --ff-only`, the other with `git fetch origin <b>:<b>`. A branch that is ahead of its remote stays as it is. If one has diverged from its remote, report it and stop.
3. **Resolve the branches.** The target must exist locally. The source may be local, or only on the remote; then merge `origin/<source>` and do not create a local branch. If either cannot be found, stop.
4. **Already merged?** If the source is already in the target (`git merge-base --is-ancestor`), say so and stop; skip the delete offer.
5. **Merge.** Switch to the target and run `git merge --no-ff <source>`, keeping git's default merge message.
6. **On a conflict**, stop and report the conflicting files. Leave the merge in progress for the user to resolve; do not resolve, abort or drop either side.
7. **Report** the target, the merge commit and the commits it brought in.
8. **Offer to delete the source branch** with `git branch -d`, if it is a local branch. Never delete it without a yes, and never use `-D` or delete a remote branch.

## Always ask first

- Merging into a protected branch. The one exception: the user explicitly allowed that branch once in this run's instructions; naming it as the target does not count.

## Never

- Push. Pushing is `/push`.
- Rebase, squash, fast-forward the merge itself, or rewrite history.

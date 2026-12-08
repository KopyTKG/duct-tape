---
name: jira-release
description: Bump the version and write the release notes for a Jira-toolchain repo - a patch (the next RC, notes for the devkits) or a release (groups the patches since the last release, store "What's new" text). Opt-in per repo; never tags or pushes.
disable-model-invocation: true
---

# jira-release

Usage:
- `/jira-release --rc` - a **patch**: the next release candidate of the current version. Patch and RC are the same thing here.
- `/jira-release --bump` - a **release**: groups the patches (RCs) since the last release.

No flag, or both: ask which one is meant.

## First

1. Find the toolchain folder; every `<toolchain>` below means it. Try in order and take the first that contains `Task.md`:
   - `toolchain_dir` in the repo's `project.md` (relative to the repo root, absolute, or `~/...`)
   - the env var `AI_TOOLCHAIN_DIR`
   - the folder this skill was loaded from, with symlinks resolved (`readlink -f`), two levels up (works for a global install)
   If none works, tell the dev and stop.
2. Read the repo's `project.md`. It must have a "Releases" section; without it, say that this repo does not release this way and stop.
3. Read `<toolchain>/Task.md` ("Releases"); its rules win over this skill. Then follow `<toolchain>/guides/release-notes.md`.

## `--rc` (patch)
1. Read the current `version` and `rc` (e.g. `2.6.2`, `rc.5`). Next RC is `rc.6`; if there is no `rc` field yet, `rc.1` of the version the dev names (ask if it is not obvious).
2. Set the `rc` field, leave `buildNumber` alone (RCs share the version's build number, as in the project rules).
3. Write the patch notes (`<toolchain>/templates/release-notes-rc.md`) from `git log <previous-tag>..HEAD`: only what changed in this RC, for the devkits to retest. File `<version>-rc<N>.md`.

## `--bump` (release)
1. Bump `version` (as the dev says) and `buildNumber` per the project rules; delete the `rc` field.
2. Write the release notes from `<toolchain>/templates/release-notes-release.md` by grouping all patch notes (`<version>-rc*.md`) since the last release into one user-facing list: merge duplicates, drop what users cannot see.

## Both
- Show the plan first (new version, `rc`, build number, notes file, which commit) and wait for OK before editing.
- Run `python3 <toolchain>/scripts/notes_check.py` on the notes until it passes; cs-CZ and en-US carry the same bullets.
- Commit the notes and the bump together, in their own commit, following the `commit` skill (its "Jira repos" rules give the key prefix and language).
- Tag only when the dev explicitly asks for it as a separate step, after the guide's checklist passes. Never push.
- A release is not a ticket state: the tickets in it keep their `state`.

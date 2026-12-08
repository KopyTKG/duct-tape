---
name: release
description: Release a user-given version from a clean protected branch (the repository's default) - changelog, version files, tag, and linked GitHub/GitLab issues.
disable-model-invocation: true
argument-hint: "[version]"
---

# Release

Requested version and extra instructions: $ARGUMENTS

## 1. Preconditions

Detect the protected branch as described under "Protected branch" in the `commit` skill (`../commit/SKILL.md` from this skill's folder). If several are protected, ask which one to release from.

Stop and report if any fails: on that branch, nothing uncommitted, and level with the remote after `git fetch --tags`.

## 2. Version

The user chooses the version. If none was given, show the recent tags and ask; do not pick one. Match the format of historic tags (for example `v1.4.2` or `1.4.2`). Question a version that already exists or is lower than the latest tag.

## 3. Collect

Gather the commits since the last tag (all commits if there is none).

If `gh` or `glab` is available and authenticated for this remote, find the issues related to those commits. If not, say issue linking was skipped.

## 4. Prepare

- Add a `CHANGELOG.md` entry for the version, in the file's existing format. Create the file if missing. Link the related issues.
- Bump the version in the project's version files (package.json, pyproject.toml, Cargo.toml and so on), including lock files where they record it.
- Run the project's checks. On failure, stop, report the cause, and ask before fixing.

## 5. Confirm

Show the version, changelog entry, changed files and linked issues. Wait for approval before committing, tagging or pushing.

## 6. Publish

1. Commit the changelog and version changes on that branch, following the `commit` skill's message rules.
2. Create the tag.
3. Push the commit and the tag. The approval in step 5 counts for this push only if it named pushing to that branch. Never force-push or move an existing tag.

## 7. Issues

List the linked issues, which ones look resolved and the evidence for each. Close only those the user confirms, with a comment naming the release.

## Repos with a "Releases" section in project.md

Applies when the repository root has a `project.md` with a "Releases" section (the Jira toolchain, see `Task.md` in this skill's repository). It adds to the steps above and wins over them where they differ. `<toolchain>` is `toolchain_dir` from `project.md`, else the env var `AI_TOOLCHAIN_DIR`, else this skill's folder two levels up (resolve symlinks). Read `<toolchain>/Task.md` ("Releases") and follow `<toolchain>/guides/release-notes.md`.

Two kinds, both from the protected branch:
- `/rc` (or `/release rc`) - a **patch**: the next release candidate of the current version (patch and RC are the same thing). Read `version` and `rc` (e.g. `2.6.2`, `rc.5`); the next is `rc.6`. With no `rc` field yet, `rc.1` of the version the user names (ask). All three live in `version_file` from `project.md`. Set `rc`, leave `buildNumber` alone (RCs share the version's build number).
- `/release X.Y.Z` - a **release**: bump `version` and `buildNumber` per the project rules, delete the `rc` field.

Instead of step 4's changelog entry (and in addition to it only if `changelog:` in `project.md` names a file):
- **Patch:** patch notes from `<toolchain>/templates/release-notes-rc.md`, from the commits since the previous tag: only what changed in this RC, for the devkits to retest. File `<version>-rc<N>.md` in `release_notes_dir`.
- **Release:** release notes from `<toolchain>/templates/release-notes-release.md`, grouping all patch notes (`<version>-rc*.md`) since the last release into one user-facing list: merge duplicates, drop what users cannot see.
- Run `python3 <toolchain>/scripts/notes_check.py` on the notes until it passes; every language in `store_languages` carries the same bullets.

Tag with the pattern in `tag_patterns` (e.g. `2.6.2-rc.6`, `2.6.2-release`), never a tag without the notes in the tagged commit. Step 7: the tickets are in Jira, not GitHub/GitLab: list the Jira keys found in the commit subjects instead of closing issues. A release is not a ticket state: the tickets keep their `state`.

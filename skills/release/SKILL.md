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

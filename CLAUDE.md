# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal Claude Code skills, one per `skills/<name>/SKILL.md`, plus the support files some of them need:

- **git skills** - `commit`, `push`, `merge`, `review`, `release` (with its shortcut `rc`), and the quick ones `ugabuga`, `fullreview`, `redneck`. Self-contained, except that `commit`'s "Jira repos" section uses `scripts/state.py`.
- **Jira toolchain** - `jira-init`, `jira-intake`, `jira-start`, `jira-manual-test`, `jira-status`: Jira tickets from RSS XML to a branch. Committing is `commit` (its "Jira repos" section), RCs and releases are `release` (its "Releases section" part). They follow `Task.md` and use `scripts/`, `templates/` and `guides/`.
- **mentor** - linked code docs for any app; uses `scripts/mentor.py`.

There is no build, lint or test tooling. `./install.sh` symlinks each skill into `~/.claude/skills`, so edits here take effect in every project. Run it again after adding a skill, and add the skill to the table in `README.md`.

## How the skills depend on each other

- `push` runs `commit` when there are uncommitted changes.
- `commit` has a "Jira repos" section (key prefix, language, note state `COMMITED`) that replaces the old `jira-commit`; `jira-start`, `jira-status` and `Task.md` rely on it.
- `release` has a part for repos with a "Releases" section in `project.md` (RC and release notes, store text, `notes_check.py`, the project's tag pattern) that replaces the old `jira-release`; `Task.md` and `guides/release-notes.md` rely on it.
- `rc` only runs `release` as `/release rc`; keep every release rule in `release`.
- `fullreview` runs `mentor` (scoped to the changed files), then `review`, then `ugabuga`, reading them from `../mentor/SKILL.md`, `../review/SKILL.md` and `../ugabuga/SKILL.md`. It only adds the order, the subagents per pass and the merged report; keep the docs, review and testing rules in those three skills.
- `release` reuses `commit`'s message rules, and is an exception to `commit`'s "never commit on a protected branch" rule. Changing that rule in one means checking the other.
- "Protected branch" in `commit` is the only definition of detection and overrides. `push`, `release`, `merge` and `review` read it from `../commit/SKILL.md`; do not copy it into them or rename the heading without updating them all.
- The Jira skills and `mentor` find the repo root ("the toolchain") through `toolchain_dir` in the consuming repo's `project.md`, the env var `AI_TOOLCHAIN_DIR`, or their own symlink two levels up. Jira skills recognise it by `Task.md`, `mentor` by `scripts/mentor.py`; keep both at the root.

## Conventions

- Only `commit`, the Jira skills and `mentor` may be triggered by Claude on its own (the Jira skills and `mentor` from phrases such as "take this ticket" or "document this app"). All others set `disable-model-invocation: true`; keep that for new skills unless the user says otherwise.
- The behaviour in each skill was chosen by the user. Ask before changing what a skill does or what it asks permission for.
- For a new skill, question the user about its behaviour before writing it.

## Jira toolchain and mentor

The Jira toolchain and `mentor` are used from other repos, so:

- Keep them project-agnostic. Project facts (Jira key, folders, build commands, routes, docs settings) belong in the consuming repo's `project.md` (see `templates/project.md`). Do not hardcode paths, ticket keys or product names here.
- `Task.md` is the Jira workflow contract. Changing it changes the behaviour in every project that uses it; keep it short and unambiguous.
- `scripts/` are stdlib-only Python 3 (no installs), runnable from any directory, and must never overwrite a note or page without `--force`.
- Templates use Czech section names because the tickets are Czech; the workflow text is English.
- Test script changes on real input (Jira XML, a real repo for `mentor.py`), writing to a temp dir.

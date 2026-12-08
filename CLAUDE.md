# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal Claude Code skills, one per `skills/<name>/SKILL.md`, plus the support files some of them need:

- **git skills** - `commit`, `push`, `release`, and the quick ones `ugabuga`, `redneck`. Self-contained.
- **task toolchain** - `task-init`, `task-intake`, `task-start`, `task-commit`, `task-manual-test`, `task-status`: Jira tickets from RSS XML to branch and commit. They follow `Task.md` and use `scripts/`, `templates/` and `guides/`.
- **mentor** - linked code docs for any app; uses `scripts/mentor.py`.

There is no build, lint or test tooling. `./install.sh` symlinks each skill into `~/.claude/skills`, so edits here take effect in every project. Run it again after adding a skill, and add the skill to the table in `README.md`.

## How the skills depend on each other

- `push` runs `commit` when there are uncommitted changes.
- `release` reuses `commit`'s message rules, and is an exception to `commit`'s "never commit on a protected branch" rule. Changing that rule in one means checking the other.
- "Protected branch" in `commit` is the only definition of detection and overrides. `push` and `release` read it from `../commit/SKILL.md`; do not copy it into them or rename the heading without updating both.
- The task skills and `mentor` find the repo root ("the toolchain") through `toolchain_dir` in the consuming repo's `project.md`, the env var `AI_TOOLCHAIN_DIR`, or their own symlink two levels up. Task skills recognise it by `Task.md`, `mentor` by `scripts/mentor.py`; keep both at the root.

## Conventions

- Only `commit`, the task skills and `mentor` may be triggered by Claude on its own (the task skills and `mentor` from phrases such as "take this ticket" or "document this app"). All others set `disable-model-invocation: true`; keep that for new skills unless the user says otherwise.
- The behaviour in each skill was chosen by the user. Ask before changing what a skill does or what it asks permission for.
- For a new skill, question the user about its behaviour before writing it.

## Task toolchain and mentor

The task toolchain and `mentor` are used from other repos, so:

- Keep them project-agnostic. Project facts (Jira key, folders, build commands, routes, docs settings) belong in the consuming repo's `project.md` (see `templates/project.md`). Do not hardcode paths, ticket keys or product names here.
- `Task.md` is the task workflow contract. Changing it changes the behaviour in every project that uses it; keep it short and unambiguous.
- `scripts/` are stdlib-only Python 3 (no installs), runnable from any directory, and must never overwrite a note or page without `--force`.
- Templates use Czech section names because the tickets are Czech; the workflow text is English.
- Test script changes on real input (Jira XML, a real repo for `mentor.py`), writing to a temp dir.

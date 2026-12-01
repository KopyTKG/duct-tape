# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Personal Claude Code skills, one per `skills/<name>/SKILL.md`. There is no build, lint or test tooling.

Each is installed by a symlink, so edits here take effect in every project:

```
ln -s "$PWD/skills/<name>" ~/.claude/skills/<name>
```

## How the skills depend on each other

- `push` runs `commit` when there are uncommitted changes.
- `release` reuses `commit`'s message rules, and is an exception to `commit`'s "never commit on main/master" rule. Changing that rule in one means checking the other.

## Conventions

- Only `commit` may be triggered by Claude on its own. All others set `disable-model-invocation: true`; keep that for new skills unless the user says otherwise.
- The behaviour in each skill was chosen by the user. Ask before changing what a skill does or what it asks permission for.
- For a new skill, question the user about its behaviour before writing it.

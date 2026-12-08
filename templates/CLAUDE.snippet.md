## Jira toolchain

Applies only in repos that have a `project.md` (Jira tasks as RSS XML). The shared toolchain lives in `<TOOLCHAIN_DIR>/` (per-project: a folder in the repo; global: the duct-tape clone, e.g. `~/duct-tape`).
Before working on a ticket in such a repo, read `<TOOLCHAIN_DIR>/Task.md` and follow it exactly.
Skills `/jira-init` (marks the folder that holds the issue XML and notes), `/jira-intake`, `/jira-start`, `/jira-manual-test`, `/jira-status` and `/jira-release` drive the steps, `/commit` commits (key prefix, note state); they locate the toolchain through `toolchain_dir` in `project.md`, the env var `AI_TOOLCHAIN_DIR`, or their own install location.
Project facts for the toolchain (work folder, branch and commit rules, build commands) are in `project.md`.
`/mentor` builds linked code docs for the repo (settings in the "Docs" section of `project.md`).

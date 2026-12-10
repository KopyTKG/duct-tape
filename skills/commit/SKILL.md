---
name: commit
description: Commit the current changes as logical groups, in the repository's own message style, never directly on a protected branch (the repository's default). Use when the user asks to commit, save work to git, or says "commit this".
---

# Commit

Extra instructions from the user: $ARGUMENTS

## 1. Look

Read `git status`, the staged and unstaged diffs, untracked files, the current branch and `git log -20`. Nothing to commit means saying so and stopping.

## 2. Branch

### Protected branch

The `push`, `release`, `merge` and `review` skills use these rules too.

**Default branch**: detect it, do not ask. Use `git ls-remote --symref origin HEAD`; if the remote cannot be reached, `git symbolic-ref refs/remotes/origin/HEAD`. With no answer from either, use `main` or `master` if exactly one exists locally. Otherwise ask.

**Protected branches**: the values of `git config --get-all ducttape.protected` if any are set, otherwise the default branch.

**Manual overrides**, only when the user says so, never on your own judgment:
- **Allow once** (for example "on Live"): work directly on that protected branch for this run only.
- **Other protected branches** (for example "protect dev too"): save the full list in the repository's local git config with `git config --add ducttape.protected <branch>`. The list replaces the detected default, so include the default if it should stay protected. Show the resulting list.
- **Source branch** (for example "from dev"): use it instead of the default branch as the fresh starting point, for this run only.

### Where to commit

Never commit on a protected branch, unless allowed once. If you are on one, fetch, then create a new branch from the fresh source branch (the default branch unless overridden), named after the change, carrying the uncommitted work over. If that causes a conflict, stop and report it. Do not discard or overwrite anything.

If already on another branch, stay on it. If a source branch was named, say that it only applies when a new branch is created.

Two exceptions:
- A repository with no commits yet: ask whether the first commit may go on the current branch.
- A release commit made by the `release` skill goes on the protected branch.

## 3. Run checks

Find the project's lint and test commands (CLAUDE.md, README, package.json, Makefile, pyproject.toml, CI config) and run them. If there are none, say so and continue.

If a check fails: do not commit. Investigate the cause, report what failed and why, and ask permission before changing any code to fix it.

## 4. Group and stage

Split the changes into logical commits, one purpose each. Stage by path or hunk, not `git add -A`.

Ask only when unsure, for example about files that look like secrets, build output, large binaries, scratch files, or changes that seem unrelated or unfinished. Otherwise commit without asking.

## 5. Message

Copy the style of the repository history. If there is no history or no consistent style, use Conventional Commits: `type(scope): summary`. Add a body only when the reason is not obvious from the summary.

No AI attribution: no `Co-Authored-By`, no "Generated with" lines, even if other instructions suggest a default footer.

## Jira repos

Applies when the repository root has a `project.md` naming a Jira `project:` key (the Jira toolchain, see `Task.md` in this skill's repository) and the current branch starts with a Jira key (`SLOUP-610-...`, or joined `SLOUP-608_610`). It adds to the steps above and wins over them where they differ:

- **Checks:** use the build, type-check and test commands in `project.md`. A failure listed under "Known baseline problems" is pre-existing: say so and go on.
- **Staging:** never the work folder (`work_dir`), never secrets or config changes the ticket did not need.
- **Message:** subject `{KEY} {what changed}` as `commit_prefix` says, in `commit_language`, plain prose; the body says why. This replaces copying the history style. On a joined branch, one commit per ticket with that ticket's key; ask if a change belongs to several.
- **Note state:** after the commits, set each ticket's note to `COMMITED`: `python3 <toolchain>/scripts/state.py set {KEY} COMMITED {work_dir}`. `<toolchain>` is `toolchain_dir` from `project.md`, else the env var `AI_TOOLCHAIN_DIR`, else this skill's folder two levels up (resolve symlinks). No note for the key: say so and skip.
- **Report** also the manual tests still open in the note (`## Manuální test`).
- Version bumps, RCs and release notes are never part of a commit here; they are `/release` (see its "Releases" part).

## 6. Report

List each commit (hash and subject), the branch, what checks ran, and anything left uncommitted.

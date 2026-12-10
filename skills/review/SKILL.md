---
name: review
description: Fresh-eyes review of the current branch's work - everything since it left its source branch plus uncommitted changes - by a subagent with no context from this session. Reports bugs, leftovers and missing tests or docs by severity, then asks which to fix.
disable-model-invocation: true
argument-hint: "[extra instructions]"
---

# Review

Extra instructions from the user: $ARGUMENTS

First read "Protected branch" in the `commit` skill (`../commit/SKILL.md` from this skill's folder). Its detection of the default branch applies here. Its "source branch" override (for example "from dev") here means: use that branch instead of the default branch to find the base.

## 1. Find the work

- **Fetch** first if there is a remote (`git fetch --prune`), so the remote branches are current. If it fails, say so and go on with what is there.
- **Base**: `git merge-base HEAD <source>`, where the source is the default branch unless overridden. Use the remote counterpart (`origin/<source>`) when it exists, so unpushed commits on the local source branch are not counted as this branch's work. If you are on the source branch itself, the base is its remote counterpart; with no remote, review only uncommitted changes.
- **Scope**: the commits from the base to `HEAD`, plus uncommitted changes (staged, unstaged and untracked files).
- If there is nothing to review, say so and stop.

## 2. Review with fresh eyes

Start **one subagent** (general-purpose) for the review. Do not do it yourself. Give it only:

- the repository path, the base commit and the instruction to read the scope with `git log`, `git diff <base>`, `git status` and the untracked files itself;
- the review brief below and the user's extra instructions.

Do not tell it what the change is for, what was discussed in this session, or what you think of the code. It may read any file in the repository for context. It must not edit files, commit, or run anything that changes state.

Review brief for the subagent:

> Review this branch's changes as someone seeing them for the first time. Report:
> - **Bugs and correctness**: logic errors, unhandled edge cases, broken behaviour, wrong error handling.
> - **Leftovers**: debug output, TODO/FIXME added in this change, commented-out code, stray or generated files, secrets or credentials.
> - **Tests and docs**: changed behaviour without tests, docs, comments or README text now out of date.
>
> For each finding give the file and line, what is wrong, a concrete case where it goes wrong (for bugs), and a severity: high (broken or unsafe), medium (likely problem), low (minor). Only report what you have checked in the code; say how sure you are when you are not certain. No style nitpicks. If you find nothing, say so.

## 3. Report and ask

- Check each finding against the code before passing it on; drop the ones that are wrong, and say how many were dropped.
- List the rest grouped by severity, high first, with `file:line` and one or two lines each. Number them.
- Ask which to fix (for example "all", "1, 3", "high only", "none"). Fix nothing before the answer.
- Fix only the chosen ones, then show what changed. Do not commit; that is `/commit`.

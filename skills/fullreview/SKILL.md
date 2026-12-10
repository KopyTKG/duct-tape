---
name: fullreview
description: Refreshes mentor's code docs for the changed files, does a fresh-eyes code review of the current branch, then the four ugabuga test passes (DEV/APE, low/high) on the whole app with the changed areas first, each pass in its own subagent. One merged report by severity, with stale docs flagged, then asks which to fix.
disable-model-invocation: true
argument-hint: "[what to focus on]"
---

# Fullreview

Focus and extra instructions: $ARGUMENTS

This skill runs three other skills in order. Read them first, from this skill's folder: `../mentor/SKILL.md`, `../review/SKILL.md` and `../ugabuga/SKILL.md`. Their rules apply unless this file says otherwise. Do not fix anything until the end.

## 1. Where to run

Ask first, as in ugabuga's "Before testing" step 1: name the target you plan to use (local app, URL, database, test account) and wait for confirmation. Then learn how to run the app and how to exercise it (ugabuga steps 2 and 3).

## 2. Code docs

Find the work as in review's step 1 (base and scope). Then read the "Docs" section of the repo's `project.md` for `docs_dir`.

- **Docs set up:** run mentor, following its skill, scoped to the changed source files (`/mentor PATH` for each changed folder). It only redoes pages whose source changed.
- **No docs yet:** ask whether to run full mentor first (it asks its own first-run questions) or go on without docs.

Pages mentor writes under `{docs_dir}` in this run are not the branch's work: leave them out of the review scope and the report, and tell the user they were refreshed.

## 3. Review

Follow review's step 2: have one subagent with no session context review the work. If there are docs, also give it `{docs_dir}` and tell it to report where the code and the docs disagree. Check each finding against the code and drop the wrong ones (the first point of review's step 3). Do not report or ask yet.

From the scope, write down the **changed areas**: the features, screens, commands or endpoints the branch touches, in the words a user would use.

## 4. Test passes

Run ugabuga's four passes in its order (DEV low, APE low, DEV high, APE high), one subagent per pass, one after another. Cover the whole app, the changed areas first. Every pass subagent gets:

- the confirmed target and how to run and reach the app; it may act only on that target;
- its persona and intensity, with ugabuga's description of them;
- the findings of the earlier passes, as reproduction steps;
- `{docs_dir}`, if there are docs;
- the instruction not to edit code, commit or fix anything, and to report what it observed in ugabuga's report format.

In addition:

- **DEV passes** get the repository path, the review's scope (base commit) and the verified review findings. They try to reproduce each finding in the running app, then go on with the rest.
- **APE passes** get the changed areas in user words, the earlier passes' user-visible breakages and the docs. No code, no diff, no review findings and no reasons why something might break; they still act only through what a user can see.

If something blocks further testing, the pass records it and works around it or stops; you then decide whether the next pass can still run.

## 5. Report and ask

One list across the review and all passes, worst first, duplicates merged, numbered. For each: what is wrong, `file:line` when known, reproduction steps when it was seen running, the source (review, pass N, or both), and severity. A review finding that a pass reproduced says so.

List separately:

- review findings no pass could reproduce;
- suspicions from code reading;
- anything that could not be run;
- **docs to fix**: pages under `{docs_dir}` that disagree with the code, or that describe something a finding showed is broken, with the page path.

Say how many review findings were dropped. Then ask which to fix. Fix only the chosen ones, show what changed, and do not commit; that is `/commit`.

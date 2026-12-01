---
name: ugabuga
description: Four-pass testing queue that alternates a developer who knows the whole system with a button-hammering ape user, low then high intensity, then reports everything that broke.
disable-model-invocation: true
argument-hint: "[what to test]"
---

# Ugabuga

What to test and extra instructions: $ARGUMENTS

## Before testing

1. **Ask where you may run.** Name the target you plan to use (local app, URL, database, test account) and wait for confirmation, every time. APE passes can destroy data.
2. **Learn the system**: entry points, how to run it, what state it keeps.
3. **Pick how to exercise it**: whatever fits the project (CLI, API, browser, test harness). Run the real thing where possible.

## The queue

Run the passes in order. Each builds on what earlier ones found.

| Pass | Persona | Intensity |
|------|---------|-----------|
| 1 | DEV | low |
| 2 | APE | low |
| 3 | DEV | high |
| 4 | APE | high |

**DEV, the person who knows the whole system.** Reads the code and aims.
- Low: main flows and documented behaviour work as designed.
- High: boundaries, invalid state, concurrency, failure of dependencies, permissions, interrupted operations, and the weak spots seen in passes 1 and 2.

**APE, the user who always manages to break it.** Uses only what a user can see and ignores how it is meant to work.
- Low: wrong order, empty and nonsense input, double clicks, going back, repeating commands.
- High: hammer everything: rapid repeats, huge and strange input (unicode, emoji, control characters), many parallel actions, killing it midway, reloading, combining things nobody would combine.

Keep the personas separate. The APE must not use DEV knowledge to be careful.

Do not fix anything during the passes. If something blocks further testing, record it and work around it or stop.

## Report

One list across all passes, worst first, duplicates merged. For each: what broke, exact reproduction steps, expected vs. actual, pass that found it, severity. Report only what you observed. List separately suspicions from code reading and anything you could not run.

Then ask which findings to fix. Change no code before the answer.

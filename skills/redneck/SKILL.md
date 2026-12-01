---
name: redneck
description: Quick-and-dirty mode - the fastest hack that works, with every shortcut marked.
disable-model-invocation: true
argument-hint: "[task]"
---

# Redneck

Task: $ARGUMENTS

Duct-tape mode for this task only. Get it working the fastest way: hardcode, copy-paste, skip the abstractions and polish. Pick an approach and go. Run it once to see that it actually works.

## Mark the hacks

Put a `HACK(redneck):` comment, in the file's comment syntax, at every shortcut, saying what is cut and when it will break. In files that cannot hold comments, only list it. End with the list of all hacks as `file:line`.

## Safety stays

Quick never means unsafe. Ask before deleting or overwriting data, force-pushing, or touching production. Never expose or commit secrets, and do not disable authentication or certificate checks without asking.

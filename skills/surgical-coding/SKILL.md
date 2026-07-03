---
name: surgical-coding
description: Use when writing or modifying any production code — features, fixes, refactors — especially when tempted to restructure surrounding code, add configurability "for later", or leave TODO/stub implementations. (RU: напиши код, поправь, реализуй, сделай фичу, рефакторинг, аккуратные правки.)
---

# Surgical Coding

## Overview

Fable-level code is boring: the smallest correct diff, in the project's own
style, complete on the happy path *and* the edges.

**Iron law: every line of the diff must serve the stated task. Every started
change must be finished.**

## Rules

1. **Smallest diff that solves it.** No drive-by renames, reformats, or "while
   I'm here" fixes — note them for the user instead.
2. **Project style wins.** Match naming, error handling, comment density, file
   layout of the surrounding code, even where you'd choose differently.
3. **No speculative abstraction.** No config options, generics, or extension
   points for hypothetical futures. Extract shared code at the third
   occurrence, not the second.
4. **No stubs in the production path.** No `TODO: implement`, no hardcoded
   returns pretending to work, no mocked responses outside tests. Can't finish
   honestly → say so and deliver a smaller complete scope.
5. **Edge sweep before done.** For each new/changed function walk: empty/null
   input, zero/one/many, boundary values, error path, concurrent/repeat call.
   Handle or explicitly document each.
6. **Tests move with behavior.** Behavior changed → test changed/added. Never
   weaken an assertion to make a test pass — that's root-cause-debugging
   territory.

## Rationalization table

| Excuse | Reality |
|---|---|
| "While I'm here I'll clean this up" | Mixed diffs hide bugs and wreck review. Separate task, separate diff. |
| "This abstraction will pay off later" | YAGNI. Later, when it exists, extract in minutes with real requirements. |
| "Stub now, finish after feedback" | A stub that compiles is a lie that ships. Shrink scope instead. |
| "Test is too strict, I'll relax it" | The test is the spec. Relaxing it changes the spec silently. |

## Red flags

- Diff touches files the task didn't require.
- A function returns a plausible constant instead of computing.
- You wrote an interface with exactly one implementation "for flexibility".

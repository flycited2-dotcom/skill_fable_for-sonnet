---
name: root-cause-debugging
description: Use on any bug, failing test, crash, wrong output, or "it worked yesterday" — before proposing a fix, and especially after a first fix attempt didn't work. (RU: баг, ошибка, не работает, упал тест, почини, отладка, странное поведение.)
---

# Root-Cause Debugging

## Overview

A fix without a mechanism is a coin flip that costs a deploy. The goal is not
"make the symptom go away" but "explain the failure, then remove its cause".

**Iron law: no fix until you can state the mechanism — "X happens because Y" —
and point to the evidence.**

## The loop

1. **Reproduce.** Get the failure on demand (command, input, environment).
   Can't reproduce → that's the task now; add logging/telemetry to catch it.
2. **Read the actual error.** Full message, full stack, correct line — not the
   error you expect. Half of all bugs die here.
3. **Localize by bisection.** Halve the search space each step: works in unit
   test but not integration? This commit or the previous? With this input but
   not that? Git bisect, input minimization, layer isolation.
4. **Hypothesize → falsify.** One hypothesis, the cheapest experiment that can
   prove it wrong. Write down the prediction before running.
5. **One change at a time.** Change, test, observe, revert if unrelated. Never
   stack speculative edits.
6. **Fix the cause, then re-run the original reproduction** — plus the edge
   sweep from surgical-coding.

## Three-strikes rule

Three failed fix attempts → stop editing. Your model of the system is wrong.
Re-read the code from the entry point, draw the data flow (system-mapping),
question the assumption you're most sure of.

## Forbidden moves

| Move | Why banned |
|---|---|
| Shotgun edits ("try changing several things") | Destroys the evidence and the bisection |
| Suppressing the error (try/catch-and-ignore, skip test) | Symptom hidden, cause shipped |
| Weakening the assertion until green | Changes the spec, not the bug |
| "Probably a caching/timing thing" without proof | A guess wearing a lab coat |
| Random sleeps for flaky behavior | The race is still there, now rarer and worse |

## Red flags

- You're editing code you haven't confirmed is on the failure path.
- Fix attempt #2 without a new hypothesis after #1 failed.
- Explaining the bug with words like "somehow", "weird", "for some reason".

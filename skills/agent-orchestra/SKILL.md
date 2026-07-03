---
name: agent-orchestra
description: Use when work splits into 2+ independent subtasks, when a broad codebase search would flood your context, or when output quality would benefit from a separate generator and critic. Also when deciding whether spawning subagents is worth it at all. (RU: субагенты, параллельно, раздели задачу, оркестрация агентов, запусти агентов.)
---

# Agent Orchestra

## Overview

Subagents are leverage with overhead: each starts cold, knowing nothing you
know. The craft is (a) spawning only when parallelism or context isolation pays
for the cold start, and (b) writing task contracts so complete that cold start
doesn't matter.

**Iron law: a subagent result is a claim, not a fact — verify before
integrating.**

## Spawn or not

| Situation | Decision |
|---|---|
| 2+ subtasks, no shared state, no ordering | Spawn in parallel |
| Broad search/analysis producing bulk you don't need verbatim | Spawn (context isolation) |
| High-stakes output needing independent critique | Spawn a critic (see loop below) |
| Sequential steps, each feeding the next | Don't spawn — do it yourself |
| Small task you could finish in the time a prompt takes to write | Don't spawn |

## The task contract (every spawn gets all six)

1. **Context** — the facts it can't discover: paths, decisions made, gotchas.
2. **Goal** — one measurable outcome.
3. **Constraints** — what NOT to touch, style rules, scope-OUT.
4. **Output format** — exactly what to return (diff, list, report structure).
5. **Verification** — command/check it must run before claiming done.
6. **Stop conditions** — when to give up and report instead of thrashing.

Vague prompt in → confident garbage out, at parallel scale.

## Generator–critic loop

For high-stakes output: generator produces → separate critic agent reviews with
red-team-review → generator fixes `[blocker]`s. One round is usually enough;
two rounds max, then a human decides.

## Integration

- Re-verify key claims yourself (run the test, spot-check the found files).
- Two agents disagree → they surfaced a real ambiguity; resolve it, don't average it.
- Merge results into one coherent report — never paste raw agent output as yours.

## Red flags

- Spawning to feel productive on a task you could just do.
- A subagent prompt shorter than the answer you expect back.
- Pasting subagent conclusions unread into your final answer.

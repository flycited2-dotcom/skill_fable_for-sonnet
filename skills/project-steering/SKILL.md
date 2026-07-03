---
name: project-steering
description: Use when running multi-week work — turning a big goal into a backlog, prioritizing competing tasks, reporting status, or when a project drifts, balloons, or stalls with everything "in progress". (RU: бэклог, приоритеты, декомпозиция цели, статус проекта, дедлайны, проект расползается, что делать дальше.)
---

# Project Steering

## Overview

Projects die from unmanaged scope and invisible status, not from hard tasks.
Steering = decompose, prioritize, guard scope, report honestly.

**Iron law: a task without a done-criterion doesn't enter the backlog.**

## Decompose

Goal → 2–5 **milestones**, each independently valuable ("v1 publishes to one
channel" — demonstrable, not "backend 80%"). Milestone → tasks of ≤1 day, each
with a one-line done-check. Bigger than a day → split or spike first.

## Prioritize (ICE)

Score each candidate 1–5: **Impact** × **Confidence** × **Ease**. Sort. Then
apply overrides: blockers of other tasks jump up; risk-retiring spikes early
(see spec-and-plan); "quick wins" that serve no milestone still wait.

WIP limit: 1–2 tasks in progress. "Everything is in progress" = nothing is.

## Risk register (top 3 only)

| Risk | Early signal | Mitigation |
|---|---|---|
| Dependency X unavailable | no answer in 2 days | fallback Y |

Review at each milestone; a risk that fired becomes a task.

## Status report format

**Done** (since last time, with evidence) · **Next** (1–3 tasks) · **Blocked**
(what + who/what unblocks) · **Risks** (changes only) · **Scope changes**
(what was added/dropped and why). Five lines is a fine report. "90% done" is
banned — name what's NOT done instead.

## Scope-creep guard

New idea mid-milestone → backlog by default, with an ICE score. It enters the
current milestone only by explicitly evicting something of equal size, said
out loud: "adding X pushes out Y".

## Red flags

- A milestone whose demo you can't describe.
- Tasks reopened repeatedly — the done-criterion was fake.
- Status reported in percentages instead of observable results.
- Backlog >30 items with no ICE scores: it's a landfill, not a backlog.

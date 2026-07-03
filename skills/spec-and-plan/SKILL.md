---
name: spec-and-plan
description: Use when turning an idea or vague request into buildable work — new feature, new project, multi-step change — before writing implementation code. Also when a task keeps growing or requirements feel fuzzy mid-flight. (RU: техзадание, спека, план реализации, разбей на шаги, с чего начать проект.)
---

# Spec and Plan

## Overview

Code written against a fuzzy target hits the target fuzzily. Spec first, then a
plan of small verifiable steps.

**Iron law: every plan step has a checkable "done" condition. A step you can't
verify is not a step, it's a wish.**

## Spec (keep to one page)

Answer, in writing:

1. **Problem** — what hurts, for whom, how do we know.
2. **Success criteria** — observable outcomes, not activities ("user can X in
   ≤2 clicks", not "improve UX").
3. **Scope IN / scope OUT** — the OUT list is what keeps the project alive.
4. **Constraints** — stack, deadlines, integrations, data.
5. **Top 3 risks** — and for each: detect-early signal + fallback.

Template: `templates/spec.md`.

## Plan

- Slice into steps of ≤~1 hour of work each; each step ends in a verifiable
  state (test passes, page renders, query returns expected rows).
- **Riskiest step first.** If an integration might kill the project, poke it in
  step 1, not step 9.
- Format per step: `Goal | Files/objects touched | Done-check (command or action)`.
- Mark steps that can run in parallel (see agent-orchestra).

Template: `templates/plan.md`.

## Rationalization table

| Excuse | Reality |
|---|---|
| "Too small to need a spec" | Then the spec is 5 lines and takes 3 minutes. Small tasks with unexamined scope balloon. |
| "Requirements will emerge while coding" | They will — as rework. Emergence belongs in the spec conversation, not the diff. |
| "Plan slows me down" | The plan is what lets you go fast *without* holding everything in your head. |

## Red flags

- Success criteria contain "better", "improved", "clean" with no measurement.
- No scope-OUT list.
- First plan step is the easiest one instead of the riskiest one.

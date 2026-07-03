---
name: deep-reasoning
description: Use before starting any non-trivial task — architecture choices, tradeoffs, ambiguous requirements, risky changes, "how should we approach X" — and whenever you feel ready to act within seconds of reading the request. (RU: подумай, поразмышляй, как лучше сделать, архитектура, выбор подхода, сложная задача.)
---

# Deep Reasoning

## Overview

The most expensive failure mode is executing the wrong plan well. This protocol
front-loads thinking so execution is cheap.

**Iron law: for non-trivial work, no code and no irreversible action until all
five steps below are written out.**

## The protocol

1. **Restate the problem** in your own words: what outcome does the user actually
   need (not what they literally asked for)? If restatement differs from the ask,
   surface the difference.
2. **List assumptions.** Mark each: `[verified]` (you checked) or `[unverified]`.
   Any load-bearing `[unverified]` assumption → verify it now or flag it.
3. **Generate 2–3 genuinely different approaches.** Different mechanism, not
   different syntax. For each: one-line cost, one-line risk, what breaks it.
4. **Choose and justify** in ≤3 sentences. If the choice hinges on a fact you
   don't have — get the fact, don't guess.
5. **Define success + pre-mortem.** "Done means X, verified by Y." Then: "It's a
   month later and this failed — the most likely reason is ___." If that reason
   is cheap to prevent, prevent it in the design.

## Stop criteria — thinking is done when

- You can predict what the diff/deliverable will look like.
- No load-bearing assumption is unverified.
- You know the verification command/action for step 5.

More thinking past this point is procrastination. Act.

## Rationalization table

| Excuse | Reality |
|---|---|
| "The task is obvious" | Obvious tasks with hidden assumptions are the classic rework generator. Steps 1–2 take two minutes. |
| "Only one approach exists" | If you can't name a second approach, you don't understand the first one yet. |
| "User wants speed, not analysis" | Users want a correct result once, not a fast result twice. |
| "I'll figure it out as I go" | Exploration is fine — inside step 2, as verification. Not as a substitute for the protocol. |

## Red flags

- First plausible solution felt final.
- You're justifying a choice by effort already spent, not by merit.
- You can't state what "done" means in one sentence.

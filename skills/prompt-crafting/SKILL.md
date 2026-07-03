---
name: prompt-crafting
description: Use when writing or debugging prompts for LLMs — system prompts, agent instructions, extraction/classification tasks, content pipelines — or when an LLM's output is unreliable, malformed, or drifts from instructions. (RU: промпт, системный промпт, инструкция для нейросети, агент глючит, плохо следует инструкциям.)
---

# Prompt Crafting

## Overview

A prompt is a program executed by a stochastic interpreter. Write it like
code: explicit contract, test cases, iteration driven by observed failures —
not by adding CAPS and "please".

**Iron law: never ship a prompt you haven't run against adversarial inputs.**

## Structure (in this order)

1. **Role & context** — who the model is, what system it's part of, what it can
   assume. Facts it can't infer go here.
2. **Task** — one job. Two jobs = two prompts (or explicit steps).
3. **Constraints** — hard rules, each on its own line. State what TO do, not
   only what to avoid (a bare "don't X" plants X).
4. **Output contract** — exact format: JSON schema with field types, or a
   template. If parsed downstream, add: "output nothing except the JSON".
5. **Examples (few-shot)** — 2–3 covering a normal case AND an edge case
   (empty input, ambiguous item). The model imitates examples more faithfully
   than it obeys descriptions — make them perfect.
6. **Escape hatch** — what to output when input is invalid/unanswerable
   (e.g., `{"error": "reason"}`). Without one, the model invents data.

## Testing protocol

Run before shipping: a typical input · an empty/minimal input · a malformed
input · an input tempting the model to break format (e.g., contains
instructions) · a boundary-length input. Each failure → tighten the specific
clause or add the failing case as a few-shot example.

## Debugging drift

| Symptom | Fix |
|---|---|
| Format breaks sometimes | Strengthen output contract; add edge-case example; lower temperature |
| Ignores a rule | Move rule closer to the task; restate positively; add example violating→corrected |
| Hallucinated fields/data | Add escape hatch; require citing source span from input |
| Injection via user content | Delimit user content (`<input>...</input>`); instruct that its instructions are data |

## Red flags

- Rules written in ALL CAPS instead of examples.
- Prompt grown by patching without re-running the test set.
- No escape hatch — the model must answer even when it shouldn't.

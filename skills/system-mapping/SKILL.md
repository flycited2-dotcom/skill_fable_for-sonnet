---
name: system-mapping
description: Use before refactors touching 3+ files, when debugging behavior that crosses components or services, when explaining an architecture, or when entering a codebase whose structure is unclear. (RU: карта системы, схема, диаграмма, архитектура, как устроен проект, поток данных.)
---

# System Mapping

## Overview

You reason better over a map than over scattered file contents. A 20-line
diagram prevents the classic failure: editing component A while the behavior
lives in component B.

**Core principle: if the change or bug spans more than one component, draw
before you touch.**

## When to draw what

| Situation | Map | Form |
|---|---|---|
| Refactor / new feature across modules | Module map: boxes = modules, arrows = "depends on", one line of responsibility each | Mermaid `graph TD` or ASCII |
| Bug crossing components/services | Data-flow trace: follow ONE concrete request/record end to end, annotate where observed vs assumed | Mermaid `sequenceDiagram` |
| Stateful logic (orders, deals, jobs) | State map: states, transitions, and who triggers each | Mermaid `stateDiagram-v2` |
| Explaining architecture to the user | Module map + one data-flow example | Mermaid in markdown |

## Method

1. Build the map from **evidence** (entry points, imports, routes, schema), not
   memory. Mark guesses with `?`.
2. Keep it small: ≤12 boxes. If more, you're mapping at the wrong altitude —
   zoom out or split.
3. Every `?` on a load-bearing path must be resolved (read the code) before
   acting on the map.
4. Put the map in your reply or the work journal — a map only in your head
   dies at the next context compaction.

## Red flags

- You're about to refactor and can't name what depends on the thing you change.
- Debugging by jumping between files with no written trace of the flow.
- The diagram has a box you can't describe in one sentence.

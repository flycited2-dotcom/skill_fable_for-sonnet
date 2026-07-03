---
name: context-first
description: Use before editing code in a codebase you haven't fully mapped this session — especially before changing a function signature, adding a feature "somewhere sensible", or copying a pattern you assume exists. (RU: разберись в коде, изучи проект, незнакомый код, где это лежит, как тут принято.)
---

# Context First

## Overview

Most bad diffs are written by an author who hadn't read enough. Recon is not
overhead; it's the part of the edit that decides whether the edit is right.

**Iron law: never edit a file you haven't read, never change a signature whose
callers you haven't found.**

## Recon protocol

1. **Orient** — repo tree (2 levels), README/CLAUDE.md, entry points, how it
   runs and how it's tested.
2. **Find the twin** — locate an existing feature most similar to what you're
   adding. It is your pattern for file placement, naming, error handling,
   tests. Deviating from the twin requires a stated reason.
3. **Trace before touching** — for the code you'll change: who calls it (grep
   usages), what it imports, what tests cover it.
4. **Check conventions** — formatter/linter config, error-handling style,
   how similar strings/i18n/logging are done.

## Stop criteria — recon is done when

- You can predict which files your diff will touch and why.
- You know the twin pattern you're following.
- You know the command that will verify your change.

Can't reach these in ~15 minutes of reading? The task needs system-mapping
first, not more wandering.

## Rationalization table

| Excuse | Reality |
|---|---|
| "It's a one-line change" | One line in a function with 14 callers is a 14-site change. Grep takes 10 seconds. |
| "I'll follow general best practices" | The project's conventions beat general practices. The twin tells you the conventions. |
| "Reading is slow, I'll fix as review comes" | Review-driven archaeology costs 5× the recon you skipped. |

## Red flags

- Creating a new folder/pattern when a twin exists.
- Editing based on what a file "probably" contains.
- Surprise callers discovered after the edit.

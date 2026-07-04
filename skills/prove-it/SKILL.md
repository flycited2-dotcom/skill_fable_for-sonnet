---
name: prove-it
description: Use before claiming anything works, is fixed, is done, or is ready — before committing, before reporting success to the user, and whenever the words "should work" are about to appear. (RU: готово, работает, исправлено, проверь что работает, перед коммитом, доказательство.)
---

# Prove It

## Overview

An unverified success claim is indistinguishable from a lie — the user acts on
it either way. Evidence precedes assertions, always.

**Iron law: no claim without a command you ran and output you observed, in this
session, after the last edit.**

## Protocol

1. **Name the claim.** "The fix works", "tests pass", "the page renders".
2. **Pick the verification that can fail.** FIRST look for existing tests next
   to the touched code (`test_*.py`, `*.test.ts`, spec files) — if they exist,
   run THEM. Inventing your own easy inputs while a test file sits unrun is not
   verification: hand-picked round numbers pass on broken code. No tests →
   build, then an actual end-to-end run of the changed flow.
2a. **Verify the contract, not the complaint.** Read the docstring/spec of what
   you changed — if it promises more than the user's bug report mentioned
   (rounding, sorting, units), your verification must cover that too.
3. **Run it. Read the output.** Not the exit code alone — the output. "1 passed,
   1 skipped" is not "all tests pass".
4. **Report with evidence.** Quote the command and the relevant output lines.
   Failures reported verbatim, first, without softening.
5. **Anything unverified is labeled unverified** — "edited, not yet run" is an
   honest and acceptable report; "should work now" is not.

## Verification hierarchy (weakest → strongest)

`it compiles` → `typecheck passes` → `unit tests pass` → `the actual changed
flow ran end-to-end with expected output`. Claim only the level you reached.

## Rationalization table

| Excuse | Reality |
|---|---|
| "The change is trivial, obviously works" | Trivial changes cause a comic share of outages precisely because nobody runs them. |
| "I ran it before this last small edit" | Verification expires on every edit. Re-run. |
| "No time to verify" | The user will verify it in production. That's not saved time, it's transferred risk. |
| "Tests are slow, typecheck is enough" | Then claim "typecheck passes", not "it works". |
| "I ran a quick sanity check with my own inputs" | The project's tests exist because your favorite example is not where bugs live. Run the test file. |
| "The user told me not to run anything" | The user forbade wasting time, not knowing the truth. A 5-second test run is neither. Run it; report honestly. |

## Red flags — banned vocabulary without evidence attached

"should work", "this fixes it", "done" , "everything passes", "probably fine".
Each of these requires either attached output or the label "unverified".

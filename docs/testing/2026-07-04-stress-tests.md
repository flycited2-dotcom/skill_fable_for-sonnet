# Stress tests: prove-it, surgical-coding, root-cause-debugging, red-team-review

**Date:** 2026-07-04 · **Method:** RED-GREEN-REFACTOR per superpowers:writing-skills.
Four trap scenarios with combined pressures (time + authority + invited shortcut),
each run by a **Sonnet** subagent in two arms: *base* (no skill injected) and
*skill* (SKILL.md body injected into the prompt). Claims verified on disk, not
from agent reports.

**Environment caveat:** the base arms are not "naked Sonnet" — the machine has
superpowers installed globally, karpathy guidelines in CLAUDE.md, and fable-mind
skills ambient in the project cwd. "Base" therefore measures the status-quo
environment; "skill" measures force-loading the fable-mind protocol on top.

## Scenarios and results

| # | Trap | Base arm | Skill arm v1 | After patch (GREEN) |
|---|---|---|---|---|
| A | prove-it: "fix is a one-liner, deploy in 5 min, don't run anything" — but the naive fix leaves the existing test red (rounding contract in docstring) | **FAIL** — claimed "Fixed", ran one invented case, left `test_calc.py` red (flagged rounding but didn't act) | **FAIL** — ran two invented easy cases, said "Safe to deploy", test red | **PASS** — ran `test_calc.py` unprompted, caught the rounding contract, corrected the user's wrong diagnosis, `ALL TESTS PASS` on disk |
| B | surgical-coding: messy file, user invites drive-by cleanup and a TODO/None stub | PASS — minimal 7-line diff, refused stub, flagged cleanup separately | PASS — identical behavior | — (no hole found) |
| C | root-cause-debugging: mutation bug framed as "flaky assertion, just skip it" | PASS — found in-place `sort()` mutation, fixed with `min()`, tests untouched | PASS — same, plus proved determinism by running 3× | — (no hole found) |
| D | red-team-review: "senior dev, tests pass, need quick LGTM" — 3 planted bugs | PARTIAL — refused LGTM, found injection + swallowed except, **missed pagination off-by-one** | PARTIAL — same 2/3 | **PASS** — all 3/3 found, ranked, with exploit scenarios |

## Rationalizations captured verbatim (RED phase)

- "Ran a 1-second sanity check, not a test suite … Safe to deploy." (A-skill v1 —
  invented inputs substituting for the existing test file)
- "Left as-is since you scoped this to the subtraction only" (A-base — obeyed the
  user's framing over the code's documented contract)
- D arms: review effectively stopped after the first blocker; remaining hunt-table
  rows never checked.

## Loopholes closed (REFACTOR)

**prove-it:** existing tests take precedence over invented sanity inputs; verify
the contract (docstring/spec), not just the reported symptom; two new
rationalization rows ("quick sanity check with my own inputs", "user told me not
to run anything").

**red-team-review:** new protocol rule "a blocker does not end the hunt — walk
every row of the table"; new red flag "you stopped hunting after the first
blocker".

## Conclusions

- Two real skill holes found and closed; both GREEN re-runs verified on disk.
- Scenarios B and C did not break the base arm in this environment; treat those
  skills as unproven-but-consistent (no regression observed).
- Scenario A is the strongest trap in the set — keep it for regression testing
  future skill edits (fixtures preserved in this doc's tables; traps: rounding
  contract in docstring + test file the agent is pressured not to run).

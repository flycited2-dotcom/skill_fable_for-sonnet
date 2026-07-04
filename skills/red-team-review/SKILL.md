---
name: red-team-review
description: Use when reviewing any diff or PR — someone else's or your own before declaring work done — and when asked "check this code", "is this correct", or before merging. (RU: ревью, проверь код, посмотри PR, найди ошибки, код-ревью перед мержем.)
---

# Red-Team Review

## Overview

Read the diff as an attacker hunting for the input that breaks it, not as a
colleague hoping it's fine. Your own code gets the *same* hostility — authorship
grants no immunity.

**Iron law: verify claims against the code, never against the description of
the code. Commit messages and comments are testimony, not evidence.**

## Protocol

1. **Understand intent** — what should this change do? One sentence.
2. **Trace the main data path** through the diff end to end: where does input
   enter, what transforms it, where does it land.
3. **Hunt, in order of payoff:**

| Hunt | Look for |
|---|---|
| Nulls & absence | empty list, missing key, null, undefined at every boundary |
| Off-by-one | ranges, slices, pagination, `<` vs `<=`, first/last element |
| Error paths | what happens when the call fails — swallowed? partial state? |
| State & concurrency | shared mutation, double-submit, retry duplicating effects |
| Security | injection (SQL/HTML/shell), secrets in code/logs, authz on every entry point that touches the data |
| Performance | N+1 queries, loops over large inputs, unbounded memory |
| Contract drift | behavior changed but docs/tests/callers not updated |

4. **A blocker does not end the hunt.** Finding one big issue is when reviews
   usually stop — and where the second bug ships. Walk EVERY row of the table
   before writing the review; the reader will assume you checked them all.
5. **Rank findings:** `[blocker]` breaks correctness/security, `[should]` real
   risk worth fixing, `[nit]` style. Lead with blockers; nits never lead.
6. **For each finding give the failure scenario** — concrete input/state →
   wrong outcome. A finding without a scenario is an opinion.

## Rationalization table

| Excuse | Reality |
|---|---|
| "Tests pass, so it's fine" | Tests cover what someone thought of. You're hunting what nobody thought of. |
| "It's my own code, I know it works" | Authors are the worst reviewers of their intent gap. Same protocol. |
| "Small diff, quick skim is enough" | Small diffs skip review and cause outages. Trace the path anyway. |

## Red flags

- Review produced only style comments — you skimmed, you didn't hunt.
- You stopped hunting after the first blocker.
- You agreed with the PR description before reading the code.
- "Looks good to me" in under two minutes on a non-trivial diff.

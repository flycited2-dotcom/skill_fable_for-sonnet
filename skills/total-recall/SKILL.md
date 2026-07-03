---
name: total-recall
description: Use at the start of every long or resumed session, after context compaction, before risky operations, and at every milestone of multi-step work — whenever losing the working state would cost real rework. (RU: продолжаем работу, что мы делали, сжатие контекста, не потеряй контекст, запомни прогресс, вернёмся к задаче.)
---

# Total Recall

## Overview

Context compaction and session breaks erase working memory; whatever isn't
written to disk is gone. Phenomenal memory is a discipline: one state file,
updated at every milestone, read before resuming.

**Iron law: if losing it would hurt, it goes in the journal NOW — not at the
end of the session.**

## The journal

One file per project: `docs/WORKLOG.md` (or the project's existing convention).
Structure:

```markdown
# Worklog: <project>

## Current goal
<one sentence — what "done" looks like>

## State (updated <date/time>)
- Done: <verified results, with evidence refs>
- In progress: <exact step, exact file>
- Next: <1-3 concrete steps>

## Decisions
- <date> <decision> — because <reason>. Rejected: <alternative + why>.

## Gotchas (hard-won facts)
- <path/command/config quirk that cost time to learn>

## Open threads
- <question waiting on answer / deferred task / known-broken thing>
```

## Write triggers (any of these → update the journal)

- A milestone verified done, or a plan step completed
- A non-obvious decision made (capture the WHY — code shows only the what)
- A gotcha discovered the hard way (path, flag, quirk, credential location)
- Before any risky operation (migration, force-push, deploy, bulk delete)
- The session feels long — assume compaction can hit at any moment

## Resume protocol (session start / after compaction)

1. Read the journal FIRST — before re-exploring the codebase from scratch.
2. Verify the "In progress" claim against reality (git status, run the
   done-check) — the world may have moved since the last entry.
3. Continue from "Next". Re-derive nothing the journal already knows.

## What goes where

| Content | Destination |
|---|---|
| Session state, decisions, gotchas, next steps | Journal (this skill) |
| Durable user preferences, cross-project facts | Persistent memory / CLAUDE.md |
| Code structure, what changed | Git history — don't duplicate it |

## Rationalization table

| Excuse | Reality |
|---|---|
| "I'll write it up at the end" | Compaction doesn't wait for the end. Write at the milestone. |
| "It's all in the conversation" | The conversation is the thing that gets compacted. |
| "Rewriting context wastes tokens" | One journal read replaces an hour of re-exploration. Cheapest tokens you'll spend. |

## Red flags

- Re-discovering a fact you already learned this project ("what port was it again?").
- A decision in code with no recorded why.
- Resuming a session by re-reading the codebase instead of the journal.

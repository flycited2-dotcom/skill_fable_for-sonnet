# fable-mind — skills that lift Sonnet 5 toward Fable 5

18 behavioral-protocol skills for Claude Code. The gap between models is mostly
behavioral — when to stop and think, how many alternatives to explore, when to
distrust a first diagnosis, when to verify instead of claiming success. These
skills encode that behavior as enforceable protocols: checklists,
anti-rationalization tables, red flags, exit criteria.

## Install

**As a plugin (recommended):**

```
/plugin marketplace add flycited2-dotcom/skill_fable_for-sonnet
/plugin install fable-mind@fable-skills
```

**As plain skills:** copy any folder from `skills/` into `~/.claude/skills/`.

## The set

| Block | Skills |
|---|---|
| Core | `fable-core` (router + honest communication) |
| Thinking | `deep-reasoning`, `idea-factory`, `spec-and-plan`, `system-mapping` |
| Code | `context-first`, `surgical-coding`, `root-cause-debugging`, `red-team-review`, `prove-it`, `agent-orchestra` |
| Design & content | `ui-design-craft`, `prompt-crafting` |
| Business & data | `seo-craft`, `marketing-copy`, `data-insight`, `project-steering` |
| Memory | `total-recall` |

`fable-core` is the entry point: it maps task types to the protocols that are
mandatory for them. Skills are written in English; descriptions carry Russian
trigger keywords so they fire on Russian prompts too.

## Design doc

See `docs/specs/2026-07-04-fable-skills-design.md`.

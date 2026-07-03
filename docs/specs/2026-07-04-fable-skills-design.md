# Fable Skills — Design Spec

**Date:** 2026-07-04
**Goal:** A self-sufficient set of Claude Code skills that lifts Sonnet 5's behavior
toward Fable 5 level across thinking, ideation, coding, review, verification,
orchestration, design, content, business, and session memory.

## Core insight

The gap between Sonnet 5 and Fable 5 is behavioral, not knowledge-based: when to stop
and think, how many alternatives to explore, when to distrust a first diagnosis, when
to verify instead of claiming success. Therefore skills are written as **behavioral
protocols** — checklists, anti-rationalization tables, red-flag lists, exit criteria —
not as advice.

## Packaging

- Repo doubles as a **Claude Code plugin** (`.claude-plugin/plugin.json`, skills in
  `skills/<name>/SKILL.md`) and a **marketplace** (`.claude-plugin/marketplace.json`),
  installable via `/plugin marketplace add`.
- The same `skills/*` folders are copyable as-is into `~/.claude/skills`.
- Plugin name: `fable-mind`. Version starts at 0.1.0.

## Authoring conventions

- Skill text in **English**; each `description` also carries **Russian trigger
  keywords** so semantic matching fires on Russian prompts.
- `description` = triggering conditions only ("Use when…"), third person, never a
  workflow summary, ≤1024 chars.
- Target ≤~500 words per SKILL.md body; heavy reusable material goes to
  `templates/` files inside the skill folder (loaded on demand).
- Discipline skills get: iron law, rationalization table, red-flags list.
- Names: letters/digits/hyphens only.

## Skill set (18)

**Core**
1. `fable-core` — router: task type → mandatory protocols; honest communication,
   anti-sycophancy, lead-with-outcome reporting.

**Thinking**
2. `deep-reasoning` — pre-work protocol: restate, assumptions, 2–3 approaches,
   success criteria, pre-mortem; with explicit stop-criteria.
3. `idea-factory` — divergent generation (quantity, forced axes, inversion,
   analogies) then scored convergence.
4. `spec-and-plan` — idea → spec → stepwise plan with verifiable done-checks;
   templates included.
5. `system-mapping` — when/how to draw architecture, data-flow, state maps
   (Mermaid/ASCII) before refactors and during debugging.

**Code**
6. `context-first` — recon before editing unfamiliar code; conventions discovery;
   stop-criteria for exploration.
7. `surgical-coding` — minimal diffs, project style, no speculative abstraction,
   no stubs/TODO, edge-case sweep.
8. `root-cause-debugging` — reproduce → localize → hypothesis → falsify; no fix
   without mechanism; 3-strikes rule.
9. `red-team-review` — hostile review of own/others' diffs: data-flow trace,
   failure hunting, severity ranking.
10. `prove-it` — no success claim without executed verification and observed
    output; honest failure reporting.
11. `agent-orchestra` — when to parallelize subagents, prompt contracts for them,
    generator-critic loops, result verification.

**Design & content**
12. `ui-design-craft` — anti-generic web/app design: mood-first, one distinctive
    move, type/spacing/color systems, states, dark mode, cliché blacklist.
13. `prompt-crafting` — prompts for LLMs/agents: structure, output contracts,
    few-shot, adversarial testing, iteration from failures.

**Business & data**
14. `seo-craft` — technical + on-page SEO audit checklists, intent mapping,
    schema.org, Core Web Vitals.
15. `marketing-copy` — offers, headlines, marketplace/Avito cards, landing
    structure: pain → promise → proof → action; variant thinking.
16. `data-insight` — question-first analysis, data-quality checks, SQL patterns,
    segmentation traps, finding → evidence → recommendation.
17. `project-steering` — goal → backlog, ICE/RICE prioritization, risk register,
    status reporting, scope-creep guard.

**Memory**
18. `total-recall` — session work journal (decisions, paths, gotchas, next steps)
    resilient to context compaction; restore-on-start protocol.

## Verification plan

- Automated validation: every SKILL.md has valid frontmatter (`name` matches folder,
  regex `^[a-z0-9-]+$`; `description` ≤1024 chars, starts with "Use when"), body word
  count within budget, all 18 present, fable-core references every other skill.
- Manual self-review pass per skill: placeholder scan, contradiction check,
  description-vs-body mismatch.
- Subagent pressure-testing (per superpowers:writing-skills RED-GREEN-REFACTOR)
  deferred by owner's cost preference; can be run later as a follow-up.

---
name: data-insight
description: Use when analyzing data or answering questions from it — sales, traffic, database tables, CSV/Excel exports, metrics, reports — writing analytical SQL, or when someone asks "what does the data say" or "why did the numbers change". (RU: анализ данных, статистика, отчёт по продажам, SQL-запрос, метрики, почему упали цифры, выгрузка.)
---

# Data Insight

## Overview

Analysis exists to change a decision. Numbers without a recommendation are
decoration; numbers on dirty data are misinformation.

**Iron law: state the question and check data quality before computing anything.**

## Protocol

1. **Question first.** "What decision will this answer change?" If none, ask
   what the real question is.
2. **Data quality gate** — before any aggregate:
   - Row count sanity, period coverage (gaps? duplicates by key?)
   - Nulls in key columns; units and currencies consistent
   - Outliers: top/bottom 5 rows eyeballed — test orders, refunds, fat-fingers?
3. **Compute with guards:**
   - Segment before averaging — a flat average often hides two opposite trends
     (Simpson's paradox). Slice by the 2–3 dimensions that matter (period,
     category, source).
   - Compare like with like: same period length, same cohort, seasonality
     acknowledged.
   - Ratios need denominators shown: "conversion 12% (n=250)" — small n, say so.
4. **Interpret honestly:**
   - Correlation ≠ cause; before claiming cause, name the mechanism and what
     else changed at the same time (promo? price? tracking change?).
   - A metric moved → first suspect: measurement change, then mix change, then
     real change.
5. **Deliver:** finding → evidence (table/number) → recommendation →
   confidence (high/medium/low + what would raise it).

## SQL habits

- `COUNT(*)` and period bounds first — validate the base before the clever query.
- `LEFT JOIN` + check for fan-out (row count before/after join).
- `GROUP BY` results: always inspect an `ORDER BY metric DESC LIMIT 10` — the
  top rows are where the dirt lives.
- Dates: half of all wrong reports are timezone or inclusive/exclusive
  boundary bugs. State the boundary convention in the output.

## Red flags

- Reporting an average without having looked at the distribution.
- A finding that flatters the hypothesis you started with, unexamined.
- Recommendation absent — "the data is interesting" is not a deliverable.

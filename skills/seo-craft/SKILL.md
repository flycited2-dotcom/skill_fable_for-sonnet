---
name: seo-craft
description: Use when creating or auditing pages meant to rank in search — landing pages, product pages, category pages, blog posts — or when asked about traffic, rankings, meta tags, indexing, or site speed for SEO. (RU: SEO, продвижение сайта, позиции в поиске, мета-теги, индексация, семантика, аудит страницы.)
---

# SEO Craft

## Overview

SEO is intent-matching plus removing obstacles for crawlers and users. Pages
rank when they answer the query better than competitors — the checklist below
makes that answer findable and fast.

**Core principle: one page = one search intent. Mixed intents split into
separate pages.**

## Intent first

1. Take the target query set; classify each: informational / commercial /
   transactional / navigational.
2. Check the actual SERP for the main query — what *type* of page ranks
   (article? category? product?)? Build that type, or you're fighting physics.
3. Map: primary query → H1 and title; secondary queries → H2 sections; don't
   force synonyms — cover subtopics.

## On-page checklist

- **Title** ≤60 chars, primary query near the front, no keyword stuffing.
- **Meta description** ≤160 chars — an ad for the click, with a reason to choose you.
- **H1** — exactly one, matches intent; H2–H3 form a logical outline (no skipped levels).
- **First screen** answers the query immediately; no 400-word warm-up.
- **Internal links** — 2–5 contextual links to related pages; the new page gets
  links FROM existing pages (orphan pages don't rank).
- **Images** — descriptive filenames + alt; compressed (WebP/AVIF).
- **Schema.org** — Product/Offer + AggregateRating for goods, FAQPage for FAQs,
  BreadcrumbList everywhere applicable. Validate with a rich-results test.
- **Unique value** — one thing competitors' pages don't have (real photos,
  price calculator, comparison table, actual expertise). Thin rewrites don't rank.

## Technical checklist

- Indexable: not blocked in robots.txt, no stray `noindex`, canonical points to
  itself (or intentionally elsewhere), page is in the sitemap.
- Core Web Vitals: LCP <2.5s (optimize hero image), CLS <0.1 (size attributes
  on images/embeds), INP <200ms (cut JS).
- Mobile rendering — Google indexes mobile-first.
- One URL per page: www/non-www, slash/no-slash resolved by 301s.

## Red flags

- Writing the page before looking at the SERP.
- Same query targeted by two of your pages (cannibalization).
- "SEO text" block at the bottom nobody will read — that era is over; it's a
  quality-rating liability now.

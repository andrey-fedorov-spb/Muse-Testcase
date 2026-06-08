---
title: 2026 Goal 1 — Reporting (zero manual prep)
stream_id: goal-reporting
layout: steps-2col
status: draft
updated: 2026-06-08 00:59
tags: [muse-os, kr, reporting, 2026-goal, information]
related: [om-information, om-meetings, goal-impact]
sources:
  - task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md
  - task/{job_search} {case} muse os and ai first execution – 2026-06-03.md
---

## 📋 Content

# Reporting — Zero Manual Prep

## Goal 1: Weekly executive reviews operate entirely on system data with no manual reporting preparation.


Reporting is the **Information layer** pointed at one audience. 
Organize the review's metrics exactly as the [Information slide](#s9) describes — then add **one** step: render the view.

### Organize the Information

1. **Identify the business entities required for reporting**

2. **Identify single source of truth** for each business entity

3. **Connectors + MCPs** - wire each source to agents — this makes the numbers **machine-readable**.

4. **Set up Access** as the data might be sensitive

### + Build the Report  *- one extra step*

5. Create a dashboard that renders the weekly review off the connected information sources.

**How to measure success**
- **Number of AI automated dashboards** 
- **Saved effort, MD/month** per dashboard
- **Data quality** - N of identified data errors

## 📐 Design notes

> **Header (all four goal slides):** under the slide title, render `## Goal N: <verbatim KR>` as a header (`.krhead`, readable sentence — not uppercase) — KR wording taken **exactly from the OKRs task doc** (Section 5). A bottom **"How to measure success"** `.callout` lists the dashboard success metrics (the `om-processes` metrics reformulated for reporting).
>
> A **big horizontal divider** (`hr.layerdiv`) precedes the **"Organize The Information"** `layerhead`; a second `hr.layerdiv` separates that block from the **"+ Build The Report"** step.
>
> The intro's **"Information slide"** is a **clickable cross-reference** — a deep link (`#s9`, the current slide number of `[[om-information]]`) that jumps straight to the Information slide. Styled `a.xref` (underlined, part colour). If the deck reorders, re-resolve `[[om-information]]`'s number. Relies on the deck's `hashchange` handler so the jump works while the deck is open.
>
> Renders as **steps-2col** (numbered badges, like the Information / Technology slides) — *not* the big-number goal template; this is deliberate, to show reporting = the Information build + 1 step. Two sections separated by big divider lines (same pattern as Technology's Software / Hardware): a **"Organize the Information"** `layerhead` over steps 1–4 (**single column**, all four stacked — each step rendered exactly as its MD line, inline bold preserved, no invented title/sub-bullet split), then `hr.layerdiv`, then a **"+ Build the Report"** `layerhead` over the single build step (full width, AI-accent badge, set apart as the one extra step). Closing **"How to measure success"** callout lists the dashboard success metrics. Part 2 indigo throughout (inherited from `.p2`). One statement per line. **No divider lines between steps — every `.vstep` here has its bottom border suppressed (`border-bottom:none`), steps 1 through 5.** The ONLY horizontal lines on the slide are the **two big `hr.layerdiv` section dividers** (before "Organize the Information" and before "+ Build the Report"). No thin line between steps, and none trailing the last step.

## 🔗 References

- **Quoted KR:** "Weekly executive reviews operate entirely on system data with no manual reporting preparation" — `task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md` (Section 5, Reporting).
- **Built on:** `[[om-information]]` (steps 1–5 are the Information layer, specialized to the review's metrics) · **feeds** `[[om-meetings]]` (the weekly review runs off it).

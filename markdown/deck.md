---
deck: MUSE OS — Implementation Approach
audience: Mo Chahdi (Executive Chairman & COO, Muse Group)
author: Andrey Fjodorov
status: draft
updated: 2026-06-08 10:25
output: presentations/muse-os-case-response-v103.html  # latest; each render increments the version, never overwrites. Always also copied to ../index.html (canonical latest; open this one).
---

# Deck manifest — MUSE OS Implementation Approach

This file is the **single source of slide order**. Atom filenames carry **no number prefix** — reorder the deck by editing the table below only, never by renaming files.

---

## Slide order

| # | File | Title | Layout |
|---|---|---|---|
| 1 | `cover.md` | What this is — cover | title |
| 2 | `structure.md` | How The Deck is Organized (structure) | structure-badges |
| 3 | `divider-part1.md` | **PART 1 — Muse OS Operational Model** | divider |
| 4 | `om-organizational-model.md` | Organizational model | steps-2col |
| 5 | `om-processes.md` | Processes | steps-2col |
| 6 | `om-decision-making.md` | Decision making | two-col |
| 7 | `om-meetings.md` | Meetings & calls | table |
| 8 | `om-technology.md` | Technology | steps-2col |
| 9 | `om-information.md` | Information | steps-2col |
| 10 | `om-people.md` | People | steps-2col |
| 11 | `divider-part2.md` | **PART 2 — 2026 Goals** | divider |
| 12 | `goal-reporting.md` | 2026 Goal 1 — Reporting | steps-2col |
| 13 | `goal-impact.md` | 2026 Goal 2 — Impact | steps-2col |
| 14 | `goal-speed.md` | 2026 Goal 3 — Speed | steps-2col |
| 15 | `goal-mna.md` | 2026 Goal 4 — M&A | steps-2col |
| 16 | `divider-part3.md` | **PART 3 — Project Management** | divider |
| 17 | `pm-change-management.md` | Change Management & Communications | steps-2col |
| 18 | `pm-project-team.md` | Project Team | table |
| 19 | `pm-project-risks.md` | Project Risks | steps-2col |
| 20 | `pm-project-cost.md` | Project Cost — Under Construction | steps-2col |
| 21 | `pm-project-timeline.md` | Project Timeline | steps-2col |
| 22 | `divider-part4.md` | **PART 4 — Examples** | divider |
| 23 | `example-ua.md` | Example 1 — AI Automation for User Acquisition | steps-2col |
| 24 | `example-nba.md` | Example 2 — AI Next-Best-Action for CRM | steps-2col |
| 25 | `example-support.md` | Example 3 — Customer Support Automation | steps-2col |
| 26 | `divider-appendix1.md` | Appendix 1 — Original Questions Addressing | table |

> **Examples = 3 slides**, each a 2-column **AI Automation | Impact** table (User Acquisition · NBA-CRM · Support). The earlier 6 candidate atoms (`example-rev-*`, `example-eff-*`) and the original `example-1/2` are retired.

**Structure:** Slide 1 (`cover`) says what this is → Slide 2 (`structure`) explains the deck → **Part 1** (4–10): the operational model (seven dimensions) → **Part 2** (12–15): the four 2026 goals → **Part 3** (17–21): project management → **Part 4** (23–24): two examples → **Appendix 1** (25): mapping to Mo's nine questions.

---

## How to build the presentation

When asked to **"render the presentation"**:

1. Read every `*.md` in `markdown/` **except this file** (`deck.md` is the manifest, not a slide).
2. Order strictly by the table above (filenames have no numbers — this table is the only order).
3. Render each atom's `## 📋 Content` as the slide body, applying the `layout:` hint + `## 📐 Design notes`. Ignore `## 📝 Notes` (backstage only).
4. Resolve `[[stream-id]]` links to slide-number references; cross-check `sources:` against `task/`.
5. Write the result to `presentations/muse-os-case-response-v2.html`.

**Format:** a true horizontal slideshow — one slide per screen, ‹ › navigation, position dots. Not a long-scroll page.

**House style:** Apple-system fonts, table-heavy, scan-friendly, Muse-teal accent, generous whitespace, one idea per slide. Content is *my plan* — levers, first moves, artifacts, calendar changes — never a restatement of the source docs.

**Status filter:** render all atoms (incl. `draft`) for the working version; render only `ready` + `final` for the audience version.

---

## Design language anchors (vocabulary to keep)

DRI ownership · Decentralized accountability · System dashboards · Async execution · "Systems scale people" · Management-led execution · Execution speed = decision-to-release · sub-14-day release · +30% Rev/FTE · +35% EBITDA/FTE · 90-day M&A integration · 10x output · Workarounds · Ownership drift · Escalation creep · System visibility loss.

---
title: 2026 Goal 3 — Speed (≤14-day release)
stream_id: goal-speed
layout: steps-2col
status: draft
updated: 2026-06-08 01:08
tags: [muse-os, kr, speed, 2026-goal, processes]
related: [om-processes, om-decision-making, pm-project-risks]
sources:
  - task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md
  - task/{job_search} {case} muse os and ai first execution – 2026-06-03.md
---

## 📋 Content

# Speed — TTM under 2W

## Goal 3: Median time from approval to release reaches **14 days or less**.


A release is one **end-to-end process** — from business need & requirements to live in production.
Same method as the [Processes slide](#s5); here, pointed at that single pipeline.

### Investigate the Pipeline

1. **Map every step** — who does what, how long it takes, who waits for whom.

2. **Find the time sinks** — mechanical work to **automate**, decision **ping-pong**, idle hand-offs, and steps that could run **in parallel**.

### + Fix It With the Whole Chain

3. **Everyone who touches it** — sales / BD → product → design → dev → QA → DevOps → marketing → ops.

4. **Improve in line with the [Processes slide](#s5)** — apply the same automation method to the gaps found.

## 📐 Design notes

> Same shape as the Reporting / Impact goal slides: **steps-2col**, **single column**, Part 2 indigo. Title + `## Goal 3: <verbatim KR>` `.krhead` (KR exact from OKRs task doc, Section 5). Two-line intro (release = one end-to-end process + same-method-as-Processes) — single newline → `<br>`. Two sections, each preceded by a big `hr.layerdiv`: **"Investigate the Pipeline"** (steps 1–2) and **"+ Fix It With the Whole Chain"** (steps 3–4). **No divider lines between steps** — every `.vstep` has `border-bottom:none`; only the two `hr.layerdiv` section lines show. The intro's and step 4's **"Processes slide"** are clickable cross-references (`a.xref` → `#s5`, the current number of `[[om-processes]]`; re-resolve on reorder). Each step rendered exactly as its MD line, inline bold preserved. Preserve every blank line.

## 🔗 References

- **Quoted KR:** "Median time from approval to release reaches 14 days or less" — `task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md` (Section 5, Speed).
- **Reframe:** a release is one **end-to-end delivery process** (business need → requirements → design → dev → QA → DevOps → live). Accelerate by investigating each step (who/how long/who waits, mechanical work to automate, decision ping-pong, inefficiencies, parallelizable steps) **with the whole cross-functional chain**.
- **Built on:** `[[om-processes]]` (same method, applied to the one release pipeline) · involves sales/BD, product, design, dev, QA, DevOps, marketing, ops · decision ping-pong relates to `[[om-decision-making]]`. **Related:** `[[pm-project-risks]]`.

---
title: Project Risks
stream_id: pm-project-risks
layout: steps-2col
status: draft
updated: 2026-06-08 09:58
tags: [muse-os, project-management, risks, failure-signals, mitigation]
related: [pm-change-management, om-processes, om-technology]
sources:
  - task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md
---

## 📋 Content

# Project Risks

### People Risks

1. **Workarounds** — side spreadsheets / private trackers outside the system.
2. **Ownership drift** — initiatives run without a clearly named DRI.
3. **Escalation creep** — decisions that belong in teams keep moving upward.
4. **System visibility loss** — decisions, progress & outcomes stop being captured in Confluence / Jira / dashboards.

**All four → addressed by change management & communications:**
1. Give people the necessary information.
2. Feedback loops — so you know what's happening.
3. Small iterations — concept → inspect → adapt.
4. Do changes people really need, that make their work easier & better.

### Technological Risks

1. **Critical dependency on one vendor** — lock-in to a single LLM / tool provider.
   - **Response:** build the system vendor-agnostic — a model gateway abstracts providers; LLMs & tools stay swappable; no lock-in.

## 📐 Design notes

> **steps-2col**, **two columns**, Part 3 amber. Left column = a **"People Risks"** `layerhead` over 4 numbered items (the task's four system-failure signals, **no per-item response**), then **one shared response block** (`.callout`): a bold label + a 4-point numbered list — all four people risks are mitigated by change management & communications. Right column = a **"Technological Risks"** `layerhead` over 1 item (vendor lock-in) with its own **"Response:"** sub-bullet. **No divider lines between items** (`border-bottom:none`). Render each line exactly as its MD line; preserve blanks.

## 🔗 References

- **People risks = the task's four system-failure signals:** "Workarounds · Ownership drift · Escalation creep · System visibility loss" — `task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md` (Section 4). One shared mitigation (change management & communications) covers all four. · **Answers Mo Q6**.
- **Technological risk:** vendor lock-in → vendor-agnostic stack (model gateway) — see `[[om-technology]]`.
- **Related:** `[[pm-change-management]]` (the mitigation) · `[[om-processes]]`.

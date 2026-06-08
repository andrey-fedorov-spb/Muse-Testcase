---
title: Technology — software & hardware
stream_id: om-technology
layout: steps-2col
status: draft
updated: 2026-06-07 19:48
tags: [muse-os, operating-model, technology, software, hardware, ai-infrastructure]
related: [om-information, om-processes]
sources:
  - task/{job_search} {doc} muse os 2026 okrs – 2026-06-04.md
  - "Lecture: Stepan Gershuni — Horizontal Patterns (AI-Centric Orgs, W2D1, 2026-05-14)"
---

## 📋 Content

# Technology — software & hardware

### Software

1. **Client application**
   The apps everyone has on their laptop — for daily work, regular tasks and to chat with AI.

2. **The LLMs**
   Choose per purpose: **public** vs **local / on-prem** — for sensitive data and cost saving.

3. **Knowledge bases & context-management systems**
   - All **databases, knowledge bases & sources of information**.
   - Clear **single sources of truth** and with explicit **ownership**.
   - How data is **added** and how it should be **read**.
   - *See next slide.*

1. **MCPs + connectors**
   A catalog of used MCP servers + connectors to **all external systems**.

5. **Model gateway**
   - Controls **spend** and sets **per-user limits** for tokens
   - **Routes** requests — simple → cheaper, hard → stronger models.

6. **Authentication, guardrails & agent access**
   Every action — from person **or** agent — from a **specific user with specific rights**.

7. **Version control**
   Central **Git-like store** for AI configurations / context / harnesses
   Shared work, version history, nothing lost

8. **Logging & traces for AI automation**
   - **Logs & traces** of key processes & decisions made by the AI agents
   - Trace back to fix issues and improve

9. **Centralized call-transcript tool**
   - Records & transcribes every call automatically.
   - Feeds the knowledge base / graph; available to people & AI.

### Hardware

1. **Where local LLMs run**
   - Decide: **on-prem servers** or the **cloud**.

2. **Where always-on agents run**
   - Agents doing **regular, repeatable jobs** can't run on a laptop.
   - They need an environment that is **always up and running** (server / cloud).

**Heavy involvement from the IT & Security teams is required.**

## 📐 Design notes

> Same look & feel as Processes / Organizational model: numbered badges in two columns. Software section — nine badges (1–4 left, 5–9 right). Then a Hardware sub-heading and two more badges (1–2). The "Software" and "Hardware" section labels render as **big highlighted header boxes** (teal), with a **big horizontal divider line** between the Software and Hardware sections. Closing IT & Security line as a highlighted box. One statement per line. No trailing divider after the last item in a column.

## 🔗 References

- **Source:** Stepan Gershuni — "Horizontal Patterns" lecture (AI-Centric Orgs, Week 2 Day 1, 2026-05-14).
- **Related:** `[[om-information]]` (the data the stack reads) · `[[om-processes]]`

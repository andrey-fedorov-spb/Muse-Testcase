---
title: Information — make the org's knowledge AI-readable
stream_id: om-information
layout: steps-2col
status: draft
updated: 2026-06-07 20:27
tags: [muse-os, operating-model, information, knowledge-graph, mcp, ai-first]
related: [om-technology, om-processes, om-people]
sources:
  - task/{job_search} {case} muse os and ai first execution – 2026-06-03.md
  - "Lecture: Stepan Gershuni — Horizontal Patterns (AI-Centric Orgs, W2D1, 2026-05-14)"
---

## 📋 Content

# Information — make the org's knowledge AI-readable

An agent can only act on what is **structured, current, and accessible**. Organizing the company's knowledge *is* the AI strategy.

1. **Identify Business Entities**
   - Identify the business entities: clients, orders, payments, deliverables, etc.
   - Define **sources for the information** — where these entities are stored.

2. **Single source of truth**
   - One **current, canonical** place per entity.
   - Agents must know **where to look** — a clear entry point.
   - Fragmented / stale data is the **#1 blocker**.

3. **Ontology / context graph**
   - Catalog the entities and **how they relate**.
   - A **knowledge graph** people and agents read.
   - **Auto-enriched** from calls and systems.

4. **Connectors + MCPs**
   - Wire each system to agents via a **connector or MCP**.
   - Build a **custom MCP** for anything without one.
   - This is what makes the data **readable by AI**.

5. **Per-division knowledge home**
   - Each division keeps its context in **one place** (repo / KB).
   - Every knowledge base / information store has a **named owner** — and it's **documented**.

6. **Access & governance**
   - **Scoped, audited** read/write per role and per agent.
   - Keep **sensitive data** out (PII); separate agent identities.

7. **How to start — lean**
   - Take **5–10 main business entities**.
   - Define the **relations between them**.
   - Understand **where the information comes from**.
   - Build the **knowledge graph** from those sources.
   - Then let **agents use it** in specific processes where these objects appear.

**Needs close work with domain / subject-matter experts** for each function.

**Typical metrics to track**
- Number of objects in the context graph.
- Number of relations between them.
- How many processes use the context graph.

## 📐 Design notes

> Numbered badges, two columns (1–4 left, 5–7 right) — same look & feel as Processes / Technology. Each item a bold title + short bullet list (one statement per line). Closing domain-experts note + "Typical metrics" as a highlighted box at the bottom. This slide elaborates the Technology slide's "Knowledge bases & context-management systems" (it points here). Grounded in the Gershuni lecture.

## 🔗 References

- **Source:** Stepan Gershuni — "Horizontal Patterns" lecture (AI-Centric Orgs, W2D1, 2026-05-14): single source of truth, ontology/context graph, connectors & MCP, per-team repos, scoped access, start-lean. · **Answers Mo Q9**.
- **Related:** `[[om-technology]]` · `[[om-processes]]`

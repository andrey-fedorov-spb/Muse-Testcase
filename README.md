# Test Case 2 — Workspace README

Self-contained workspace for the **MUSE OS Head of Operations case response** to Mo Chahdi. Built from **atomic markdown files** (one per slide) assembled into a **single self-contained HTML deck**.

Principle: write content once in small reusable atoms; (re)assemble into the deck on demand.

> **Authoritative rules live in `rules/`** — read them first:
> - `rules/rule - presentation structure and design.md` — how the deck is built & styled (format, structure, build process, design).
> - `rules/rule - tone of voice.md` — how slide content is written.
> This README only explains the workspace layout; the rules files win on any conflict.

---

## Folder structure

```
Muse-Testcase/
├── README.md            ← this file (workspace map)
├── index.html           ← CANONICAL LATEST deck — always a copy of the newest version; open this one
├── task/                ← source-of-truth inputs (case brief, OKRs, PDFs) — referenced, not restated
├── markdown/            ← atomic slide files + deck.md (the manifest)
│   └── deck.md          ← MANIFEST: the single source of slide ORDER + render instructions
├── rules/               ← authoritative rules (structure/design + tone of voice)
└── presentations/       ← rendered HTML decks, versioned (…-v2, -v3, …); only the last 10 kept
```

Helper (in this folder): **`scripts/finalize-deck.sh <N>`** — copies version N → `index.html`, prunes `presentations/` to the last 10, and opens `index.html`. Self-locating (finds this folder from its own path). Run it after each render (`bash "…/Muse-Testcase/scripts/finalize-deck.sh" 103`). It avoids the `cd`+write permission prompt.

---

## How order works (IMPORTANT — changed from the old scheme)

- **Order lives in ONE place: `markdown/deck.md`** (the manifest table). It is the single source of slide order.
- **Filenames carry NO order** — no `NN-` prefix, no `order:` frontmatter. Reorder the deck by editing `deck.md` only.
- `deck.md` also holds the `output:` pointer to the latest version and the build/house-style notes.

## Atomic MD file schema (`markdown/*.md`)

```yaml
---
title: Processes — finding & automating work   # slide title (Title Case for headers)
stream_id: om-processes                          # canonical kebab-case id (for [[links]])
layout: steps-2col                               # renderer hint (see below)
status: draft                                    # draft · ready · final
updated: 2026-06-07 21:50                         # bump on EVERY change (YYYY-MM-DD HH:MM)
tags: [muse-os, operating-model, processes]
related: [om-information, om-technology]
sources:
  - task/{job_search} {case} muse os and ai first execution – 2026-06-03.md
---

## 📋 Content
[Slide content only — no design hints here.]

## 📐 Design notes
> [Layout/visual hints: "two columns", "highlighted box", colours, spacing, etc.]

## 🔗 References
- Related: [[om-information]] · Source anchors with section refs.

## 📝 Notes   (optional, backstage — not rendered)
```

**Layout values in use:** `title` · `structure-badges` (the "How The Deck is Organized" number-badge slide) · `divider` (full-screen Part divider) · `steps-2col` (numbered badges, two columns — the **default content format**) · `two-col` · `table` · `big-number` (Part 2 goal slides) · `list-grid` · `flow` (examples).

---

## Deck shape (current)

Cover → Structure → **Part 1 Operational Model** (Organizational model · Processes · Decision making · Meetings & calls · Technology · Information · People) → **Part 2 2026 Goals** (Reporting · Impact · Speed · M&A) → **Part 3 Project Management** (Change Mgmt · Team · Risks · Cost · Timeline) → **Part 4 Examples** (Revenue · Efficiency) → **Appendix 1** (Mo's nine questions).

**Per-part colours** (defined once in CSS `:root`, carried across every slide of the part + its divider): Part 1 teal `#0d9488` · Part 2 indigo `#4f46e5` · Part 3 amber `#d97706` · Part 4 violet `#7c3aed` · Appendix slate `#475569`.

---

## Render / iterate workflow

1. **Edit the source** — the atom in `markdown/` (and bump its `updated:`). Never edit the HTML directly.
2. **Regenerate** — copy the current version to the next (`…-vN+1.html`) and apply the change there; incremental by default (only changed slides), full regen only on request.
3. **Point the manifest** — set `deck.md` `output:` to the new version.
4. **Finalize** — `bash "…/Muse-Testcase/scripts/finalize-deck.sh" <N>` → updates `index.html`, prunes to last 10, opens it.

The HTML is **derived** — produced only from the MD atoms + the rules. To change anything, edit the MD first.

---

## Resuming after a context refresh

Read, in order: this README → `rules/` (both files) → `markdown/deck.md` (manifest + order) → the atom(s) you're working on. `index.html` is the latest rendered deck. The newest versioned file in `presentations/` (and `deck.md`'s `output:`) tells you the current version number.

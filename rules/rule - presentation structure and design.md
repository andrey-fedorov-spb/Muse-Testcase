# Rule — Presentation Structure & Design

How Andrey wants presentations built. Inferred from his requests while building the Muse OS deck.

## Format & navigation
- **One self-contained HTML file** — no external dependencies.
- **A real slideshow, not a scroll page** — one slide per screen, navigate **left / right** (arrow buttons, arrow keys, swipe).
- **Position indicator** — clickable **dots** along the bottom + a slide counter (`n / total`); divider slides styled distinctly in the dot strip.
- **Print-friendly** — one slide per page.
- **No vertical scrolling (mandatory)** — every slide must fit on one screen. Size content and split dense slides so nothing is scrolled or clipped; never rely on an internal scrollbar.
- **Versioning** — each render is a **new file** (`…-v2`, `-v3`, …); never overwrite an existing one.
- **Keep only the last 10 versions** — in `presentations/`, retain the **10 most recent** renders; when creating a new version, delete anything older than the last 10.
- **`index.html` = canonical latest** — after every render, copy the new version to `index.html` in the test-case-2 root (name never changes; always points at the latest).
- **Always open `index.html`** after regenerating — not the versioned file.
- **Default content-slide format** — numbered badges in two columns (like Processes / Organizational model), until told otherwise.
- **Per-slide copy-link button (mandatory on every slide)** — a small, deliberately **subtle** control (light-gray, semi-transparent, gray font) in the **bottom-right corner**, labelled clearly so its purpose is obvious (e.g. "Copy link to this slide"). Clicking it copies a **deep link to that specific slide** (`…#sN`) to the clipboard; opening such a link jumps straight to that slide. Hidden in print.
- **Clickable cross-slide references.** When a slide names **another slide in the deck** (e.g. "the Information slide", "the Processes slide"), render that text as a **clickable in-deck link** (`a.xref`, underlined, in the part colour) that jumps straight to the referenced slide. The link target is a deep link (`#sN`) resolved from the referenced atom's `stream_id` to its **current slide number** — re-resolve if the deck reorders; never hard-code an order assumption in the source. Requires a `hashchange` handler in the deck JS so the jump works while the deck is open (not only on initial load).

## Structure
- **Open with a cover** ("what this is" — one plain-language line), then a **structure slide that explains the deck's organization — mandatory in every presentation.**
- **Split into clearly labelled Parts**, each introduced by a **full-screen divider** (PART 1, PART 2, …), plus an **Appendix** at the end.
- **Divider layout (consistent across all Parts):** (1) **PART N** eyebrow, (2) the **part name** as the header, (3) **space**, (4) a **1–2 line explanation in gray** of what the part is about, then (5) a small **gray "·"-separated list** of the part's slides. No horizontal rule. Bigger fonts (sparse slide). Each divider's background is the Part colour.
- **One idea per slide.**
- **Every slide shows both labels** — the **Part name** (e.g. "Part 1 — Operational Model") *and* the **slide's own title**, both visible on every content slide.
- **Per-part colour-coding carries everywhere (mandatory).** If the deck's Parts are colour-coded, the Part colour is used on **every slide of that part — not just the divider**. Apply it to that part's **headings/kickers, highlighted & important text, accents, badges, table accents, callouts, and the divider background**. Each part is rendered in its own colour so it's instantly recognizable. Current palette: Part 1 teal `#0d9488` · Part 2 indigo `#4f46e5` · Part 3 amber `#d97706` · Part 4 violet `#7c3aed` · Appendix slate `#475569`.
- **Order lives in one place — the manifest file `deck.md`** (the single source of slide order). Content lives in the MD atoms, whose **filenames carry no order** (no number prefix); reorder by editing `deck.md` only. **(mandatory)**

## Build & source
- **NEVER edit the rendered HTML directly — ever. (mandatory, no exceptions.)** Every change, however small, starts in the MD atoms. The HTML is *only* ever produced by regenerating from the atoms. Hand-editing the HTML — even "just this once" or "for speed" — is forbidden.
- **MD files are the single primary source** — content **and** design notes **and** everything. **(mandatory)**
- **Respect the MD's line splitting (mandatory).** Render text exactly as it is split in the atom's `## 📋 Content`: every authored line break is preserved on the slide — a **single newline → `<br>`** (line break, tight spacing). **Never merge separate MD lines into one, and never split one MD line into several.** Line breaks are authored in the MD, never decided at render time — if a break needs adding or removing, edit the MD, not the HTML.
- **Never drop empty lines (mandatory).** Every blank line in the MD `## 📋 Content` is preserved as **vertical space** in the HTML — one blank line = one line of vertical gap (e.g. a `<br>` or equivalent spacer), and **N consecutive blank lines = N lines of gap**. Blank lines are intentional spacing the author put there; never collapse, swallow, or "tidy" them away. More blank lines in the MD → more space on the slide.
- **Never mix content and design notes.** The `## 📋 Content` section holds content only; **all** design/layout hints (e.g. "highlighted box", "bullet list") live in `## 📐 Design notes`. **(mandatory)**
- **HTML is generated purely from the MD files + these rules** — never authored or edited as the source.
- **Order is fixed: update the MD first, then regenerate the HTML from it.** Never edit the HTML directly to change content.
- Each MD atom stamps **`updated: YYYY-MM-DD HH:MM`** in its frontmatter, refreshed on **every** change.
- **Regeneration is incremental by default** — re-render only the slides whose atom changed since the last build; skip unchanged atoms to save work.
- **Full regeneration only when explicitly requested** ("full regen") — then rebuild every slide from all MD + these rules.
- Built from **atomic markdown files** (one per slide) in `markdown/`, rendered to HTML in `presentations/`.
- **Source-of-truth inputs** live in `task/` and are referenced, not restated.

## Design / house style
- **Colours defined in ONE place (mandatory).** The whole palette (incl. every Part colour) lives in CSS `:root` variables; everything else references those variables (`var(--part2)`, `var(--teal)`, …). Never hard-code colour hexes across the file — change a colour once in `:root` and it updates everywhere.
- **Apple-system fonts**, generous whitespace, scan-friendly.
- **Muse-teal accent**; tables used heavily.
- **Big-number callouts** for key metrics; **bullet lists over one-liners**.
- **Consistent templates** across similar slides; **no decorative boxes** that don't add content.
- **Highlight key words** within statements with **bold** (or an appropriate accent colour) so each line reads fast and clearly — visually appealing, never flat walls of uniform text.
- **Several items → always a bullet-point list** (never run them into one sentence) — including inside callout boxes (e.g. *Key Principles*, *How to measure success*).
- **Visually separate the blocks.** Distinct parts of a slide (a heading vs. its body, one statement vs. the next, a list vs. a closing note) must be split with **clear vertical space** — at least one blank line of gap between them — never run together as one dense block. Generous spacing > cramming.
- **Less text → bigger font.** The less content a slide carries, the larger the type. Sparse slides (covers, dividers) must use big, readable text — never small.
- **One statement per line.** Split each statement onto its own short line; never pack multiple statements into one long line. Favour many short, scannable lines over a few dense ones.
- **No trailing divider line (mandatory — verify on every render).** Horizontal line delimiters separate items only — never render one after the **last** item in a list/column. The final item in any list has no bottom rule. **Known trap:** the `.vstep` component draws a `border-bottom` on every step; CSS `:last-child` removes it only for the literal last child, so any step that is followed by an `hr`, `callout`, `layerhead`, or section break **still draws a stray line** → it must be suppressed explicitly (`border-bottom:none`). After every render, check each step group's last item — and any group where the author wants no inter-step lines at all — and kill stray `.vstep` borders. Do not rely on `:last-child` alone.
- **Slide title sits on a full-width part-colour banner (mandatory).** On every content slide the title (`h2.section`) is rendered in **white** on a **solid, edge-to-edge band in that part's colour** (Part 1 teal · Part 2 indigo · Part 3 amber · Part 4 violet · Appendix slate), driven by the per-part `var(--teal)` override so it recolours automatically per part — never hard-code the colour. The Part kicker stays as coloured text *above* the banner. **Exception:** the structure/agenda slide spans all parts, so its title stays unbanded (dark ink, no background).
- **Headers in Title Case (mandatory).** In every header, **every word starts with a capital letter** — slide titles, Part labels, section labels (e.g. Software / Hardware), and callout-box headers. **Exception: articles (`a` / `an` / `the`) stay lowercase** — never capitalize an article (e.g. "Organize the Information", "+ Build the Report") — *unless* the article is the first word of the header.

---
name: html-theme
description: >
  Produce standalone dark minimal HTML for the user to open in a browser —
  one page or a small multi-page site that links together. Use only when the
  user wants HTML instead of markdown (e.g. "HTML page", "standalone report",
  "openable page", "HTML artifact", multi-page briefing). Do not use for normal
  chat answers or simple markdown files.
---

# Standalone HTML pages

Self-contained `.html` the user can open locally. **Theme is fixed** — copy the template; do not invent a new look.

## When

**Yes:** multi-section briefing, status report, decision write-up, runbook, comparison, or a **small multi-page site** when one scroll would be too long.

**No:** ordinary Q&A, short answers, repo docs that should stay `.md`, app UI, emails.

If unsure, ask once — or default to markdown.

## One page vs many

| Choose | When |
|--------|------|
| **Single file** | Fits a short skim (~one sitting). Default. |
| **Multi-page folder** | Complex topic: distinct audiences, deep digressions, or clear chapters (overview / detail / runbook). |

**Split for manageability**, not for its own sake. Prefer 2–5 pages. Each page should still skim in under ~2 minutes.

**Do not** build a mini-app (no router, no build step). Plain files + relative links.

## How — single page

1. Copy `assets/template.html` to the output path.
2. Fill title, lede, meta, **on-page TOC** links, sections. **Keep the CSS/JS.**
3. Verdict first → evidence → actions.
4. Report the path (open if helpful).

Reference: `assets/sample.html`.

## How — multi-page

1. Create a folder, e.g. `checkout-latency/` (or name the user asked for).
2. Copy `assets/template.html` once per page (`index.html` + siblings). **Identical CSS/JS on every page** — copy, don’t restyle per page.
3. **Relative links only** (`findings.html`, `index.html`, `runbook.html#steps`). Works offline via `file://`.
4. **On-page TOC** (Contents) is per-page sections only — not the whole site.
5. `index.html` = hub when a hub helps. Depth pages don’t re-explain everything — link back.

Reference: `assets/sample-site/` (one possible layout, not the only one).

### Where to put cross-page links

**There is no fixed chrome.** Do **not** always put a top-right tab bar. Choose placement that fits the topic and how someone will move through it:

| Placement | Fits when |
|-----------|-----------|
| **Hub map** on the overview (KV list, cards, or short list of pages) | Briefing with a clear “start here,” then optional depth |
| **Inline links** in prose and callouts | Narrative flow (“proof is in Detail”, “do this in Actions”) |
| **Prev / next** (`.page-turn`) at the bottom | Linear chapters / story order |
| **`.site-nav` bar** (top or under title) | Frequent jumping across 3+ peer pages; same bar on every page |
| **Footer link row** | Quiet secondary nav; content stays primary |
| **Mix** | Common: hub map + inline links + optional prev/next; skip a global bar if it adds noise |

Mark the current page with `aria-current="page"` **when** you use a repeated nav. Keep labels short. Reuse existing classes (`.site-nav`, `.page-turn`, `.kv`, lists) — don’t invent a new nav design system.

### Splitting guide

- **Overview / index** — verdict, metrics, what to do, map of the rest  
- **Deep dive** — tables, diagrams, evidence  
- **Runbook / actions** — steps, checklist, commands  
- Extra pages only if a chapter is still too heavy  

Cross-link where a human would look next. One idea owns one home page — avoid duplicating essays.

## Writing (short attention)

- **Lead with the point.** First screen = what matters + what to do.
- **Cut.** One idea per paragraph. Kill filler.
- **Scan structure.** Short headings, bullets, metrics before prose.
- **One viz per story.** Extra charts are noise.
- **Plain language.** Precise, not clever.
- **End with actions or sources** — or a clear link to the next page.

## Structure (default spine, per page)

1. Title + lede + meta  
2. Summary  
3. Body (plus whatever cross-page links this page needs)  
4. Next steps and/or page-turn if useful  
5. Notes / sources  

Drop empty sections. Rename freely. Multi-page nav is **not** a required header block.

## Visual rules

- Black background, white/gray text, system fonts only. **Color only for meaning:** `ok` · `warn` · `bad` · `info`.
- Use existing classes only (including optional `.site-nav`, `.page-turn`).
- TOC: leave as-is (**hidden by default**, fixed gutter, active section, never reflows; `t` to open).
- Code: template Copy control (`data-copy`). Tables: sticky headers.
- Self-contained pages. No CDN. No webfonts. No new look.

## Diagrams & modalities

Sample patterns are **not a checklist**. **Choose what best explains this content.** Topology → flow/layers. Timing → sequence/timeline. Tradeoffs → matrix/split. Procedure → steps/checklist. Skip viz if a sentence is enough. New SVGs only in the same visual language.

## Code

Short samples. `code-block` + `language-*` (ts/js/bash/json/py).

## Done when

- Opens offline (`file://` or local server), readable, skimmable  
- Multi-page: every link works; no orphan pages; nav placement fits the content  
- No placeholders / “Replace me”; no reinvented theme  
- Complexity matches the topic — not a design portfolio  

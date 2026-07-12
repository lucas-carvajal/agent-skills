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

1. Resolve this skill’s directory (folder containing this `SKILL.md`).
2. Copy the template (keep CSS/JS intact):
   ```bash
   cp "<skill-dir>/assets/template.html" "./<slug>.html"
   ```
   Use a path the user asked for if they named one; otherwise `./<slug>.html` (short kebab-case slug from the title).
3. Fill title, lede, meta, **on-page TOC** links, sections. Replace every `{{…}}` and stub text.
4. Verdict first → evidence → actions.
5. Report the full output path (open if helpful).

**Do not** load `assets/sample.html` or `assets/sample-site/` on every run. Copy the template only. Open a sample **only** if you need a layout reference for a specific component — never ingest all samples by default.

## How — multi-page

1. Create a folder, e.g. `./<slug>/` (or the path the user asked for).
2. Copy `assets/template.html` once per page (`index.html` + siblings). **Identical CSS/JS on every page.**
3. **Relative links only** (`findings.html`, `index.html`, `runbook.html#steps`). Works offline via `file://`.
4. **On-page TOC** is per-page sections only — not the whole site.
5. `index.html` = hub when a hub helps. Depth pages don’t re-explain everything — link back.
6. Report the folder path and entry file (`index.html`).

Reference layout (human demo only): `assets/sample-site/`. Same rule — don’t load the whole demo unless needed.

### Where to put cross-page links

**There is no fixed chrome.** Do **not** always put a top-right tab bar. Choose placement that fits the topic:

| Placement | Fits when |
|-----------|-----------|
| **Hub map** on the overview | Clear “start here,” then optional depth |
| **Inline links** in prose/callouts | Narrative flow |
| **Prev / next** (`.page-turn`) | Linear chapters |
| **`.site-nav` bar** | Frequent jumping across 3+ peer pages |
| **Footer link row** | Quiet secondary nav |
| **Mix** | Hub map + inline + optional prev/next is common |

Mark the current page with `aria-current="page"` when you use a repeated nav. Keep labels short.

### Splitting guide

- **Overview / index** — verdict, metrics, what to do, map of the rest  
- **Deep dive** — tables, diagrams, evidence  
- **Runbook / actions** — steps, checklist, commands  

Cross-link where a human would look next. One idea owns one home page.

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
3. Body (plus cross-page links if needed)  
4. Next steps and/or page-turn if useful  
5. Notes / sources  

Drop empty sections. If the page has only ~2–3 short sections, skip filling the on-page TOC (leave it empty or omit links).

## Components (prefer these)

| Class / pattern | Use |
|-----------------|-----|
| `.metrics` / `.metric` | KPI strip |
| `.callout.ok` / `.warn` / `.bad` / `.info` | Status callouts |
| `.kv` / `.kv-row` | Key–value facts |
| `.table-wrap` + `table` | Data tables (sticky headers built-in) |
| `.tag` / `.tag.ok` etc. | Compact status chips |
| `.chart` / `.bar-row` | Relative bar comparison |
| `.spark-grid` / `.spark-card` | Tiny trends |
| `.timeline` | Event story |
| `.steps` | Numbered procedure |
| `.checklist` + `.check` | Done / open / blocked |
| `.endpoint` | API surface |
| `.split` / `.panel` | Side-by-side options |
| `.diagram` | SVG wrapper + caption |
| `.code-block` + `[data-copy]` | Code samples |
| `.site-nav` / `.page-turn` | Multi-page (optional) |

**You may invent additional components** when none of the above fit — keep the same visual language (tokens, spacing, borders, semantic color only). Prefer extending existing patterns over a one-off look.

### Code block markup

```html
<div class="code-block">
  <div class="code-head">
    <div class="code-head-meta">
      <span class="code-lang">Shell</span>
      <span class="code-label">optional label</span>
    </div>
    <button type="button" class="code-copy" data-copy>Copy</button>
  </div>
  <pre><code class="language-bash">echo hello</code></pre>
</div>
```

Languages: `ts` / `js` / `bash` / `json` / `py` (and aliases). Keep samples short.

## Visual rules

- Black background, white/gray text, system fonts only. **Color only for meaning:** `ok` · `warn` · `bad` · `info`.
- Prefer the component table; new components only when needed and on-theme.
- TOC: leave control as-is (**hidden by default**, fixed gutter, never reflows content; `t` to open).
- Self-contained pages. No CDN. No webfonts. No restyling the template chrome.
- Diagrams: readable gaps; labels not overlapping nodes; color only on the hot path. One diagram type per section unless both earn space.

## Diagrams & modalities

Sample patterns are **not a checklist**. **Choose what best explains this content.** Topology → flow/layers. Timing → sequence/timeline. Tradeoffs → matrix/split. Procedure → steps/checklist. Skip viz if a sentence is enough.

## Done when

- Output path is correct; file opens offline (`file://` or local server)
- Skimmable; no `{{…}}` / “Replace me” / invent-a-theme
- TOC `href`s match section `id`s (if TOC used)
- Multi-page: every relative link works; no orphan pages; nav placement fits content
- Complexity matches the topic — not a design portfolio

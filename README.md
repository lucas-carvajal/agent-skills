# agent-skills

Collection of [Agent Skills](https://agentskills.io) for coding agents (Grok, Codex, Claude Code, Cursor, Copilot, and others).

Each skill is a folder with a `SKILL.md` (and optional `assets/`, `scripts/`, `references/`).

## Install

### Option A — `npx skills` (recommended)

Uses the open [Skills CLI](https://skills.sh) to install into the right agent directories:

```bash
# Browse skills in this repo
npx skills add lucas-carvajal/agent-skills --list

# Install all skills from this repo
npx skills add lucas-carvajal/agent-skills

# Install one skill
npx skills add lucas-carvajal/agent-skills --skill html-theme

# Global (user-level) install
npx skills add -g lucas-carvajal/agent-skills --skill html-theme

# Target specific agents
npx skills add lucas-carvajal/agent-skills --skill html-theme --agent claude-code cursor
```

Also works with a full URL:

```bash
npx skills add https://github.com/lucas-carvajal/agent-skills
```

Update installed skills later:

```bash
npx skills update
```

### Option B — clone + symlink

Best when you **develop** skills in this repo and want tools to load them live:

```bash
git clone git@github.com:lucas-carvajal/agent-skills.git ~/github/agent-skills
cd ~/github/agent-skills
./install.sh
```

`install.sh` symlinks each `skills/*` into common homes (`~/.grok/skills`, `~/.codex/skills`, `~/.claude/skills`, `~/.cursor/skills`, `~/.agents/skills`) when those parents exist.

Re-run after adding a skill. Edit under this repo; agents pick up changes via symlink.

## Skills

| Skill | Description |
|-------|-------------|
| [`html-theme`](./skills/html-theme/) | Standalone dark minimal HTML pages or multi-page sites (instead of markdown) |

## AGENTS.md / CLAUDE.md snippets

**Installing a skill is enough** for most tools: agents see the skill’s `description` and can load it when the task matches.

**Snippets are optional always-on nudges.** Use them when you want a stronger default, e.g. “for standalone HTML, always use `html-theme`.”

| Piece | Role |
|-------|------|
| `skills/<name>/` | The skill itself (install via npx or `./install.sh`) |
| `snippets/<name>-AGENTS.md` | Short text to paste into agent instruction files |

**How to use a snippet**

1. Open the file under [`snippets/`](./snippets/) (one file per skill that needs a nudge).
2. Paste it into the agent’s global or project instructions:

| Tool | Typical file |
|------|----------------|
| Grok | `~/.grok/AGENTS.md` or project `AGENTS.md` |
| Codex | `~/.codex/AGENTS.md` or project `AGENTS.md` |
| Claude Code | `~/.claude/CLAUDE.md` or project `CLAUDE.md` / `AGENTS.md` |
| Cursor | project rules / `AGENTS.md` as you use them |

`./install.sh` does **not** paste snippets for you — only symlinks skills.

When adding a skill, add `snippets/<name>-AGENTS.md` only if a global one-liner is useful; skip it for skills that should stay purely on-demand.

## Add a skill

1. Create `skills/<name>/SKILL.md` with YAML frontmatter (`name`, `description`).
2. Add `assets/` / `scripts/` as needed.
3. Optionally add `snippets/<name>-AGENTS.md` for an AGENTS/CLAUDE one-liner.
4. Document install with `npx skills add lucas-carvajal/agent-skills --skill <name>`.
5. Open a PR. After merge, consumers can install with Option A or re-run `./install.sh`.

## Layout

```text
agent-skills/
  skills/
    <skill-name>/
      SKILL.md
      assets/            # optional
  snippets/
    <skill-name>-AGENTS.md   # optional always-on one-liner
  install.sh             # local symlink install (not snippets)
  README.md
```

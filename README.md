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

## AGENTS.md one-liners

Optional global nudges: see [`snippets/`](./snippets/). Paste into:

| Tool | File |
|------|------|
| Grok | `~/.grok/AGENTS.md` |
| Codex | `~/.codex/AGENTS.md` |
| Claude | `~/.claude/CLAUDE.md` or project `CLAUDE.md` |

## Add a skill

1. Create `skills/<name>/SKILL.md` with YAML frontmatter (`name`, `description`).
2. Add `assets/` / `scripts/` as needed.
3. Document install with `npx skills add lucas-carvajal/agent-skills --skill <name>`.
4. Open a PR. After merge, consumers can install with Option A or re-run `./install.sh`.

## Layout

```text
agent-skills/
  skills/
    <skill-name>/
      SKILL.md
      assets/            # optional
  snippets/              # optional AGENTS.md lines
  install.sh             # local symlink install
  README.md
```

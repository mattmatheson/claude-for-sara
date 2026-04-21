# Setup Checklist

Run `./verify.sh` first — it'll tell you which of these you already have.

## Phase 1 — Required (30 min)
- [ ] **Homebrew** — `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
- [ ] **Node.js** — `brew install node`
- [ ] **Git** — `brew install git`
- [ ] **GitHub CLI** — `brew install gh` then `gh auth login`
- [ ] **Claude Code** — `npm install -g @anthropic-ai/claude-code`

## Phase 1 checkpoints
- [ ] `claude --version` returns a version
- [ ] `gh auth status` shows you logged in
- [ ] `claude` starts, authenticates, opens a session

## Phase 2 — Make it yours (30 min)
- [ ] Copy `configs/starter-claude.md` to `~/.claude/CLAUDE.md` and personalize
- [ ] Try all four permission modes (Normal, Auto-Accept, Plan, YOLO)
- [ ] Do the auto-memory exercise (guide 18)

## Phase 3 — First MCPs + skills (30 min)
- [ ] Copy `configs/starter-settings.json` to `~/.claude/settings.json`
- [ ] Replace `REPLACE_WITH_HOME` with `/Users/your-username`
- [ ] Restart Claude Code, verify with `/mcp`
- [ ] Copy `commands/*.md` to `~/.claude/commands/`
- [ ] Try `/yolo`, `/safe`, `/commit` in a test folder

## Phase 4 — Pick your upgrade paths (an afternoon each)

### Recommended apps (pick what sounds interesting)
- [ ] **Obsidian** — `brew install --cask obsidian` (for guide 13)
- [ ] **VS Code** — `brew install --cask visual-studio-code` (for guide 05)
- [ ] **Ghostty** (nicer terminal) — `brew install --cask ghostty`
- [ ] **MacWhisper** (transcription) — download from https://goodsnooze.gumroad.com/l/macwhisper (for guide 08)
- [ ] **Tailscale** — https://tailscale.com/download (for guides 04, 10)

### Optional deeper tools
- [ ] **Docker Desktop** — `brew install --cask docker` (for guide 07 n8n)
- [ ] **Ollama** — `brew install ollama` (for local models, guide 16 heartbeat)
- [ ] **1Password CLI** — `brew install --cask 1password-cli` (for guide 03)
- [ ] **Python 3** — usually already installed; `python3 --version` to check
- [ ] **Postgres / Supabase CLI** — only if you're building a DB-backed project (guide 09)

## Phase 5 — Deep stack (as needed)
These have their own guides. Do them when you have a specific need, not upfront.

- [ ] Heartbeat + launchd scheduling (guide 16)
- [ ] Neo-style iMessage agent (guide 17)
- [ ] Voice TTS hook (guide 14)
- [ ] claude-brain sync across machines (guide 20)
- [ ] RandomPhoneBuilds publishing (guide 19)
- [ ] 1Password vault + service account (guide 03)
- [ ] Firecrawl web scraping (guide 12)
- [ ] Tailscale mesh networking (guide 10)

## Quick-check commands
```bash
./verify.sh                        # What's installed on this machine
cat ~/.claude/CLAUDE.md            # Global instructions (if set up)
cat ~/.claude/settings.json        # MCP servers + hooks (if set up)
ls ~/.claude/commands/             # Your slash commands
/mcp                               # (inside Claude) list connected MCPs
/memory                            # (inside Claude) view project memory
```

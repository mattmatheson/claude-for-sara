# Claude for Sara

Hey Sara — this is your onboarding repo. It's the full setup: everything Tyler gave Matt back in March, plus everything Matt has evolved to since. The goal is to get you from "I've used Claude in the app" to "I have a full personalized Claude Code stack" at your own pace.

## How to use this repo

1. Clone it:
   ```bash
   cd ~
   git clone https://github.com/mattmatheson/claude-for-sara.git
   cd claude-for-sara
   ```
2. Start Claude Code in this folder:
   ```bash
   claude
   ```
3. Say `start onboarding me` and Claude will walk you through the guides one by one.

The repo's own `CLAUDE.md` tells Claude how to onboard you, so you don't have to manage the process yourself — just talk to it.

## What's in here

```
.
├── CLAUDE.md                        Instructions for your Claude Code agent
├── README.md                        This file
├── setup-checklist.md               Full tool checklist
├── verify.sh                        Script that checks what you have installed
├── guides/
│   ├── 01-claude-code-basics.md     Shortcuts, permission modes, slash commands
│   ├── 02-mcp-servers.md            The superpowers — MCP servers explained
│   ├── 03-secrets-management.md     1Password CLI + Keychain
│   ├── 04-remote-control.md         Continue Claude Code from your phone
│   ├── 05-vs-code-setup.md          Claude Code extension + multi-repo
│   ├── 06-hooks-and-skills.md       Custom hooks, slash commands, YOLO/safe
│   ├── 07-n8n-workflows.md          Self-hosted workflow automation
│   ├── 08-media-pipeline.md         MacWhisper + Downie + Transloader
│   ├── 09-databases.md              Postgres, Supabase, Neo4j
│   ├── 10-tailscale-mesh.md         Multi-machine networking
│   ├── 11-security-skills-mcp.md    Vetting skills and MCP servers
│   ├── 12-firecrawl-scraping.md     Web scraping + API doc extraction
│   ├── 13-obsidian.md               Local knowledge management
│   ├── 14-voice-soundboard.md       Make Claude talk (TTS + celebrity clips)
│   ├── 15-milanote-vs-obsidian.md   Comparison for creative workflows
│   ├── 16-heartbeat-cron-jobs.md    Autonomous agent scheduling
│   ├── 17-imessage-integration.md   Read & send iMessages from Claude
│   ├── 18-auto-memory-system.md     The file-based memory system (NEW)
│   ├── 19-randomphonebuilds-publishing.md  GitHub Pages publishing pattern (NEW)
│   ├── 20-claude-brain-sync.md      Cross-machine sync strategy (NEW)
│   ├── 21-matts-current-stack.md    Reference: exactly what Matt runs today (NEW)
│   └── 22-playwright-automation.md  Browser automation recipes with Playwright (NEW)
├── configs/
│   ├── starter-settings.json        5 MCP servers ready to install
│   ├── starter-claude.md            A CLAUDE.md template for your own machine
│   └── get-to-know-you.md           Questionnaire Claude uses to personalize your setup
└── commands/
    ├── yolo.md                      Auto-accept mode skill
    ├── safe.md                      Ask-permission-for-everything skill
    └── commit.md                    Smart git commit skill
```

## The path

Not everyone wants all 22 guides at once. Here's the recommended order:

- **Phase 1 — Install** (30 min)
  - Homebrew, Node, Git, GitHub CLI, Claude Code
  - Run `./verify.sh` to confirm
- **Phase 2 — Make it yours** (30 min)
  - Write your first CLAUDE.md using `configs/starter-claude.md`
  - Try all four permission modes
  - Start using the auto-memory system (guide 18) — tell Claude three things about yourself, quit, restart, ask what it knows
- **Phase 3 — First MCPs + first skills** (30 min)
  - Install the 5 starter MCP servers (guide 02) from `configs/starter-settings.json`
  - Copy `/yolo`, `/safe`, `/commit` into `~/.claude/commands/`
- **Phase 4 — Pick your upgrade path** (an afternoon each)
  - Obsidian vault (guide 13) — if you want a long-form knowledge base
  - Voice TTS (guide 14) — if you want Claude to talk back
  - Heartbeat / autonomous Claude (guide 16) — if you want Claude working while you sleep
  - iMessage integration (guide 17) — if you want to text your agent
  - RandomPhoneBuilds-style publishing (guide 19) — if you want a personal content site
  - claude-brain sync (guide 20) — when you have more than one Mac
- **Phase 5 — Deep stack** (as needed)
  - 1Password secrets management (guide 03)
  - n8n workflows (guide 07)
  - Tailscale mesh (guide 10)
  - Firecrawl web scraping (guide 12)
  - Anything else you want

You do NOT need all 22. Get through phase 3 and you're already in the top 5% of Claude Code users.

## Why this exists

Matt wanted you to have the version he'd wish someone had handed him when he started. Guides 1-17 are the same ones his cousin Tyler wrote for him back in March. Guides 18-22 are Matt's own additions covering everything he's built since.

If anything is unclear, text Matt. Or ask Claude — that's kind of the point.

— Matt

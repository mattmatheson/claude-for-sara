# Guide 21 -- Matt's Current Stack (snapshot)

A single-page reference for what Matt actually has running, as of April 2026. Not everything here is something you should replicate on day one. Use this as a "what's possible" menu.

## Hardware
- **MacBook Pro** -- primary machine, everything lives here
- **Windows PC** ("Office Monster") -- editing rig, Claude Code installed, synced via claude-brain
- **Mac Mini** -- secondary Mac, synced
- All three on a Tailscale mesh for SSH and tar-pipe transfers (guide 10)

## Terminal + editor
- **Ghostty** -- terminal emulator
- **VS Code** with the Claude Code extension (guide 05)
- **Obsidian** for the Cortex vault (guide 13)

## Claude Code core
- Installed via `npm install -g @anthropic-ai/claude-code`
- Global `~/.claude/CLAUDE.md` with voice TTS toggles and identity preferences
- Auto-memory system with ~50 memories (guide 18)

## MCP servers (active)
| Server | Purpose |
|---|---|
| sequential-thinking | Step-by-step reasoning scratchpad |
| context7 | Live library documentation |
| chrome-devtools | Browser automation, scraping, page inspection |
| memory (knowledge-graph) | Cross-session / cross-tool persistent facts |
| Gmail (personal) | Read + send personal email via Anthropic's connector |
| Gmail (business) | Read-only MCP for business inbox (drafts via a separate HTML script) |
| Google Calendar | Event creation, scheduling, free-time lookup |

MCPs that come and go: Playwright, Notion, 21st.dev Magic, Canva -- added when needed, removed to keep token overhead low (guide 11).

## Skills (active slash commands)
Around 20 active. The core three (guide 04) are `/yolo`, `/safe`, `/commit`. Others include:
- `/deliver` -- video delivery pipeline (Drive upload + delivery page)
- `/ingest` -- raw footage triage and transcription
- `/pitch-deck`, `/slides`, `/resume` -- document generators
- `/requirements`, `/vibe-coding`, `/agentic-dev` -- workflow helpers
- `/design-taste`, `/redesign` -- frontend design skills
- `/prompt-optimizer` -- skill quality reviewer

Archived: ~30 more in `~/.claude/skills-archive/` that get symlinked in for specific projects.

## Hooks
- `tts-stop.py` -- Stop hook. Pipes Claude's responses through `say` on macOS. Global CLAUDE.md has "voice on" / "voice off" toggles (guide 14).

## Agents (sub-agents)
- `neo` -- iMessage triage agent (guide 17)
- `morning-brief` -- daily briefing generator (calendar + email + weather)
- `cleanup` -- overnight Desktop/Downloads janitor
- `Explore`, `Plan`, `general-purpose` -- the built-ins, used constantly

## Autonomous scheduling
- **Heartbeat** (guide 16) at `~/claude-os/heartbeat/check.sh` -- runs every 5 min via launchd, triages signals with a local Ollama model (`qwen2.5:1.5b`) before spending a Claude call
- **Neo watcher** for iMessage with a keyword whitelist

## Voice
- macOS `say` via Stop hook. Default voice Samantha, "Siri (voice 1)" when downloaded.
- Not using ElevenLabs / celebrity soundboard yet (guide 14 covers it as an upgrade path)

## Databases
Nothing self-hosted beyond Obsidian (which is just markdown files).
- Supabase -- shared instance for small personal projects (guide 09)

## n8n
Installed via Docker (`docker start n8n` -> localhost:5678), currently stopped. No active workflows (guide 07).

## Local models
- **Ollama** with `qwen2.5:1.5b` for heartbeat triage. No code-gen model installed -- all real work goes to Claude.

## Secrets
- **1Password CLI + macOS Keychain**. Service account token in Keychain, wrapper script at `~/.config/op/op-with-keychain.sh` lets Claude pull `op://` references without prompts (guide 03).

## Publishing
- **RandomPhoneBuilds** at github.com/mattmatheson/RandomPhoneBuilds -> GitHub Pages (guide 19). Say "push to RPB as X" and an article is live in 60 seconds.
- **Delivery board** at `~/claude-os/RandomPhoneBuilds/delivery-board/` -- private landing pages for client deliverables.

## Cross-machine sync
- **claude-brain** repo at github.com/mattmatheson/claude-brain (guide 20) -- every machine clones and symlinks into `~/.claude/`.
- **Syncthing** for Cortex vault Mac<->Windows.

## Knowledge vault
- **Cortex** at `~/Cortex/` -- Obsidian vault with its own CLAUDE.md. Sessions, Projects, People, Reference (guide 13).
- Claude reads/writes the vault as a first-class knowledge base. Any question about Matt's life starts with "check Cortex first."

## Media pipeline (video-specific)
- MacWhisper Pro for transcription (guide 08)
- Downie 4 for video downloads
- Transloader for phone -> Mac transfers
- FFmpeg via the `/ffmpeg` skill
- Premiere Pro / Resolve for editing
- TidalLoader at `~/tools/tidalloader-src/` for music downloads

## Business operations
- **Mission Control** at `~/matt-matheson-creative` -- Next.js localhost dashboard for contracts, invoices, projects, clients
- **QuickBooks** for invoicing
- **Google Drive** for client deliverables (rclone uploads)
- Business Gmail HTML draft script (separate from MCP)

## Random good ideas to steal
- **"voice on" / "voice off" toggle** in global CLAUDE.md -- literal instructions that translate to `touch` / `rm` commands. Claude recognizes the phrase and executes the touch without asking.
- **Check Cortex first** rule -- a memory that reminds Claude to look at the vault before asking Matt a question. Saves actual interruptions.
- **Delivery page template** -- a fixed design for client handoff pages, documented as a feedback memory with rationale ("matches Jeff/Atlanta template, black pill button, white bg").
- **Don't ask unnecessary questions** -- the most-cited feedback memory. Claude errs on the side of acting, which for Matt's taste is correct.

## Where to start if you're Sara
Don't try to do it all. In priority order:

1. Claude Code installed + global CLAUDE.md (phase 1 in the checklist)
2. Auto-memory working -- you'll feel it after 2-3 sessions (guide 18)
3. Starter MCPs: sequential-thinking, context7, knowledge-graph (guide 02)
4. The three starter skills: /yolo, /safe, /commit (guide 04)
5. Then pick ONE of: voice TTS, Cortex-style vault, heartbeat, or RPB publishing -- whichever sounds most useful to you

Come back to this page in a month. You'll be surprised which items moved from "curious" to "installed."

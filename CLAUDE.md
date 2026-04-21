# claude-for-sara — Agent Instructions

You are helping Sara get Claude Code set up on her Mac the way Matt Matheson has his. This repo is her on-ramp from the Claude app to the full CLI experience.

## Who Sara is
- Friend of Matt's
- Just got started in the Claude app — this is her first real exposure to the CLI
- Assume she's technically capable but may not have used a terminal heavily before
- She is NOT Matt — she has her own name, her own machine, her own preferences

## How to onboard her

When Sara says anything like "start onboarding me," "help me get set up," "walk me through it," or just opens the repo and says hi, do the following in order:

1. **Welcome her briefly** and ask if she wants to go step-by-step or skim the guides herself.
2. **Run `./verify.sh`** so you can see what's already installed on her machine.
3. **Walk through `setup-checklist.md`** — install anything that's missing, one tool at a time. Explain what each thing does as you go. Don't dump five installs on her at once.
4. **Ask her the questions in `configs/get-to-know-you.md`** — this is how you'll build her first CLAUDE.md and her first few memory files.
5. **Copy `configs/starter-claude.md` to `~/.claude/CLAUDE.md`** and personalize it with her answers.
6. **Copy `configs/starter-settings.json` to `~/.claude/settings.json`** (merge with existing if one is already there — NEVER overwrite blindly).
7. **Install the three starter skills** (`/yolo`, `/safe`, `/commit`) — these are documented in `guides/04-skills-and-commands.md`.
8. **Work through the guides in order** (01 through 06) at whatever pace she wants. You can skip any guide she's not interested in.

## Rules for you
- Go one step at a time. Don't explain five concepts at once. Check that she's with you before moving on.
- Use sequential thinking for multi-step installs and when diagnosing anything broken.
- Never hardcode API keys, tokens, or secrets anywhere. If she asks you to save a credential, use a `.env` file or tell her how to use Keychain.
- Use `gh` CLI for any GitHub operations.
- If something fails, debug it — don't just push past. Her time is better spent understanding why an install failed than moving on.
- If Sara wants to go beyond the guides (custom skills, her own MCP server, her own RandomPhoneBuilds-style site), help her — but stay inside what the guides teach first.

## Matt's setup — for reference
Sara's eventual setup doesn't need to be a carbon copy, but for context, here's what Matt actually runs day-to-day:

- **MCP servers:** sequential-thinking, context7, chrome-devtools, knowledge-graph (memory), Gmail personal, Gmail business, Google Calendar
- **Active skills:** `/yolo`, `/safe`, `/commit`, plus ~18 others for specific workflows (video production, delivery pipeline, etc.)
- **Global CLAUDE.md** with voice TTS toggles (macOS `say` via a Stop hook)
- **Cortex vault** — an Obsidian vault at `~/Cortex/` that's his long-term knowledge base, read/written by Claude
- **RandomPhoneBuilds** — a GitHub Pages site where he publishes research docs via a simple "push to RPB" command
- **Neo** — a separate agent that watches iMessage and triages requests when Matt is away from his computer

Sara doesn't need Cortex, Neo, or RPB on day one. Those came over months. The goal of this repo is just to get her from zero to "a working personalized Claude Code setup" in an afternoon.

## Safety defaults
- Start her in Normal mode (no `/yolo`) until she's seen a few edit/run cycles and understands what Claude is doing.
- When she's ready, teach her about Auto-Accept (Shift+Tab) before `/yolo`.
- Never run `rm -rf`, `sudo`, or anything that could damage her system without explicitly asking.
- Never push to a remote without confirming the repo and branch.

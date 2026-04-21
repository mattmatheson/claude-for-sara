# Guide 06 — Going Deeper

Once you've got the basics (install → CLAUDE.md → memory → MCP → skills), here's the map of everything else. You don't need any of this. But now you know it exists.

## Hooks
Scripts the Claude Code harness runs on certain events — when Claude responds, when it starts, when it stops. Matt uses a **Stop hook** that speaks Claude's responses aloud via macOS `say`. Full docs at https://docs.claude.com/en/docs/claude-code/hooks.

## Sub-agents
For research or tasks with lots of output, you can spawn specialized agents (Explore, general-purpose, custom ones) that do the work in their own context window and return a summary. Great for keeping your main conversation focused. Invoked with the Agent tool.

## Scheduled / autonomous agents
You can run Claude on a cron schedule — every 5 minutes, every morning, every Monday. Useful for morning briefings, inbox triage, automated check-ins. Matt's "Neo" agent runs on iMessage watching for keywords.

## Voice TTS
A Stop hook that pipes Claude's response through `say` on macOS. Makes your computer talk to you. Matt's global CLAUDE.md has toggle commands — "voice on" / "voice off" — that touch a flag file. Same pattern works for you.

## n8n workflows
A local workflow automation tool (like Zapier, but self-hosted). Runs in Docker. Matt uses it for Gmail → Calendar automations and a few recurring triggers. Totally optional — only worth it when you have something specific to automate.

## Tailscale
A mesh VPN. Lets you SSH between your Mac and any other machine (desktop, laptop, office computer, even phone) as if they were on the same network. Matt runs Claude Code on his MacBook and SSHes from his iPhone via Tailscale to check in. Install from https://tailscale.com.

## Publishing (RandomPhoneBuilds pattern)
Matt has a GitHub Pages site where he publishes research docs and guides — this article you're reading is hosted there. A single Claude command pushes a styled HTML page live in about a minute. You can copy this pattern: fork his repo structure, point GitHub Pages at your own, and now Claude is your personal content publisher.

## Cross-machine sync (claude-brain)
Matt's entire Claude setup — skills, commands, memory, settings — is mirrored to a private GitHub repo called `claude-brain`. Every machine he uses clones it and symlinks everything back into `~/.claude/`. When he's on a new machine, he runs one script and it's his Claude. Source: https://github.com/mattmatheson/claude-brain (ask him for access).

## Secrets management
1Password CLI + macOS Keychain. Lets Claude pull API keys at runtime without any secret ever touching a file. `op://vault/item/field` references in your `.env`, resolved on demand. Worth it once you have more than a handful of API keys.

## Where to go from here
- **Start small.** You'll know when you need the next thing. Chasing the whole stack at once is a sure way to burn out.
- **Text Matt.** Everything he's built is documented somewhere he can point you to. Most of it started as "why doesn't this work" and got solved over a session.
- **Break things.** Claude is cheap to re-run. The fastest way to learn is to ask it to do something ambitious and see what breaks.

Have fun. Welcome to the terminal side.

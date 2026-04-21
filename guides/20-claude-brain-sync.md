# Guide 20 -- Cross-Machine Sync with claude-brain

## The problem
You'll end up with Claude Code on more than one machine -- laptop, desktop, maybe a Mac Mini or a Windows PC. You want the same skills, the same CLAUDE.md, the same memory, the same commands on every machine, and you want edits made anywhere to flow to the others.

Anthropic doesn't ship a sync feature yet. Matt's solution is a private GitHub repo called **claude-brain** that holds all the sync-worthy files. Every machine clones the repo and symlinks the files back into `~/.claude/`. One `git pull` on any machine brings changes forward.

## What gets synced vs. what stays local

| Item | Sync? | Why |
|---|---|---|
| `CLAUDE.md` | YES | Global instructions, voice, personality |
| `settings.json` | YES | MCP servers, hooks, permissions |
| `commands/` | YES | Custom slash commands |
| `skills/` | YES | Active skills |
| `skills-archive/` | YES | Archived skills |
| `agents/` | YES | Agent personas |
| `hooks/` | YES | Stop hooks, pre-tool hooks |
| `projects/*/memory/` | YES | Auto-memory files |
| `plans/` | YES | Saved plans |
| `.credentials.json` | NO | OAuth tokens, machine-specific |
| `settings.local.json` | NO | Machine-specific overrides by design |
| `sessions/` | NO | Session state, machine-local |
| `history.jsonl` | NO | Conversation history, machine-local |
| `file-history/`, `cache/`, `paste-cache/` | NO | Temp / regenerated |
| `telemetry/` | NO | Analytics, not useful cross-machine |

Rule of thumb: personal config and authored content sync. Runtime state and secrets don't.

## Repo structure

```
claude-brain/
├── CLAUDE.md
├── settings.json
├── commands/
├── skills/
├── skills-archive/
├── agents/
├── hooks/
├── plugins/
├── memory/             Project memory files (flattened here)
├── bootstrap.sh        First-time setup on a new Mac
├── sync.sh             Pull latest + re-link
├── bootstrap-win.ps1   Windows version
└── platform/
    ├── macos.sh
    └── windows.ps1
```

## bootstrap.sh -- what it does on a fresh Mac

```bash
#!/bin/bash
BRAIN="$HOME/claude-brain"
CLAUDE="$HOME/.claude"

# Back up anything existing
[ -f "$CLAUDE/settings.json" ] && cp "$CLAUDE/settings.json" "$CLAUDE/settings.json.bak"

# Symlink sync-worthy items
for item in CLAUDE.md settings.json commands skills skills-archive agents hooks plugins plans; do
    target="$BRAIN/$item"
    link="$CLAUDE/$item"
    [ -e "$link" ] && rm -rf "$link"
    ln -sf "$target" "$link"
    echo "Linked: $item"
done

# Memory symlink (path-encoded)
mkdir -p "$CLAUDE/projects/-Users-$(whoami)"
rm -rf "$CLAUDE/projects/-Users-$(whoami)/memory"
ln -sf "$BRAIN/memory" "$CLAUDE/projects/-Users-$(whoami)/memory"

echo "Done. Run 'claude' to verify."
```

## Daily workflow

Start of day:
```bash
cd ~/claude-brain && git pull
```

After making changes (new skill, updated memory, changed setting):
```bash
cd ~/claude-brain && git add -A && git commit -m "sync: what you changed" && git push
```

Or use the one-liner:
```bash
./sync.sh   # pulls, re-runs bootstrap to verify symlinks, done
```

## The path problem (cross-OS)

Claude Code stores project memory under a path-encoded folder name. On a Mac that's `-Users-yourname-projectpath`. On Windows that's `-C-Users-yourname-projectpath`. Different keys, same memory.

Fix: in the Windows bootstrap, create a junction from `-C-Users-yourname` to the same shared memory folder. Both machines end up reading/writing the same files regardless of OS.

## Windows-specific notes

- Windows supports symlinks if you enable Developer Mode (Settings -> For Developers -> Developer Mode), or run as admin.
- TTS hooks using macOS `say` don't work. Swap for PowerShell `Add-Type -AssemblyName System.Speech`.
- Set `git config core.autocrlf true` to handle line endings.
- Credentials land in `%USERPROFILE%\.claude\.credentials.json` as plaintext -- never sync this file.

## Why git-based sync over Obsidian Sync / iCloud / Dropbox

Matt tried all three. Git wins because:

- **You control what syncs.** Exclude secrets explicitly in `.gitignore`.
- **Merge conflicts surface clearly.** iCloud silently picks a winner; git asks you.
- **History is free.** Every edit to a skill is a commit with a diff you can undo.
- **Machines can be offline.** No "waiting for sync" weirdness.

## If you want this

- Create a private GitHub repo named `claude-brain` (or whatever)
- Copy your existing `~/.claude/` contents into it (skipping the NO-sync items above)
- Write a `bootstrap.sh` like the one above
- On every machine: clone, run bootstrap, done

Matt's repo is at https://github.com/mattmatheson/claude-brain -- ask him for read access if you want to see a live example.

## When this earns its keep

The first week it feels like setup overhead. By month two, when you buy a new machine and get from "fresh Mac" to "my exact Claude setup" in 15 minutes by running one script, you'll get it.

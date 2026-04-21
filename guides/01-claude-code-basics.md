# Guide 01 — Claude Code Basics

## What Claude Code is
Claude Code is Anthropic's official CLI. You run `claude` in a folder, and Claude becomes a coding agent with full access to the files in that folder. It can read, write, run commands, commit to git, drive a browser, and use custom skills you've defined.

The app you've used before is a chat window. Claude Code is an agent — it stays in one folder with you, remembers context across a session, and actually does work.

## Starting a session
```bash
cd ~/some-project
claude
```
The first time you run it, it opens a browser tab for Anthropic login. After that, starting a session is just `claude`.

To resume your last session after you quit:
```bash
claude --resume
```

## Permission modes
Claude has four. You cycle the first three with `Shift+Tab`.

### Normal (default)
Asks before running commands, editing files, or running tools. Best for learning — you see every action.

### Auto-Accept
Auto-approves file edits and safe commands. Still shows you everything but doesn't stop to ask. Most common day-to-day mode once you're comfortable.

### Plan Mode
Read-only. Claude can look and think but can't change anything. Great for "explain this codebase to me" or "tell me what you'd do" before actually doing.

### Dangerously Skip Permissions (YOLO)
```bash
claude --dangerously-skip-permissions
```
No permission prompts at all. Only use in folders where a mistake is recoverable. Matt uses this most of the time in his own projects with a `/yolo` skill that narrows the scope to safe operations.

## Keyboard shortcuts

| Shortcut | What it does |
|---|---|
| `Enter` | Send your message |
| `Shift+Enter` | New line without sending |
| `Shift+Tab` | Cycle permission modes |
| `Escape` | Clear the current input |
| `Escape, Escape` | (empty input) Open the rollback menu — undo the conversation to any earlier point |
| `/` | Open the slash-command menu |
| `Ctrl+C` | Cancel the current tool/action (press twice to exit) |

## Slash commands
Type `/` to see all available ones. The built-in ones you'll use most:

| Command | What it does |
|---|---|
| `/help` | Show help |
| `/memory` | View and manage Claude's memory for this project |
| `/compact` | Compress the conversation to save context |
| `/clear` | Start fresh (clears context — use with care) |

## Rollback
Hit `Escape, Escape` when your input is empty. You'll see a list of earlier points in the conversation. Select one to rewind. Think of it as an "undo" for your chat.

## Tips for your first week
1. **Be specific.** "Build me a website" is too vague. "Create an index.html with a hero, nav, and footer using Tailwind" is better.
2. **Let Claude read before you ask it to write.** "Read these three files and tell me what you think" is a great opener.
3. **Course-correct bluntly.** "Stop, that's not what I meant, I want X instead" is exactly the right tone.
4. **Start in Normal mode.** Watch what Claude does for the first few sessions. Move to Auto-Accept when you trust it on this kind of work.
5. **Commit often.** A bad edit session is recoverable if you've committed. Install the `/commit` skill from guide 04.

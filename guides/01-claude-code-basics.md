# Claude Code Basics

## What is Claude Code?

Claude Code is Anthropic's official CLI tool for using Claude as a coding agent directly in your terminal. It can read/write files, run commands, search the web, control your browser, manage git repos, and much more. It's the most capable AI agent harness available right now.

## Key Shortcuts

| Shortcut | What It Does |
|----------|-------------|
| `Enter` | Send your message |
| `Shift+Enter` | New line (without sending) |
| `Shift+Tab` | Cycle through permission modes (Normal > Auto-Accept > Plan Mode) |
| `Escape` | Clear current input |
| `Escape, Escape` | When input is empty, opens rollback/rewind menu |
| `/` | Opens slash command menu |
| `Cmd+T` | New terminal tab (Ghostty) |

## Permission Modes

Claude Code has 4 permission levels. You cycle through the first 3 with `Shift+Tab`:

### Normal Mode (default)
Claude asks permission before running commands, editing files, etc. Best for learning and understanding what it's doing.

### Auto-Accept Mode
Claude auto-approves file edits and safe commands. It still shows you what it's doing but doesn't stop to ask. Good for when you trust what it's working on.

### Plan Mode
Read-only. Claude can look at code and think, but can't modify anything. Great for exploring a codebase or having it analyze something without risk.

### Dangerously Skip Permissions (YOLO Mode)
Fully autonomous. Claude does whatever it needs without asking. This is NOT in the Shift+Tab cycle. You launch it from terminal:

```bash
claude --dangerously-skip-permissions
```

**WARNING:** Only use this in sandboxed/isolated environments or when you fully trust what Claude is doing. It can delete files, run any command, etc. with zero confirmation. A safer version is to combine it with an AllowedTools whitelist in your settings.

## Conversation Management

### Rollback / Rewind
Hit `Escape, Escape` when your input is empty. You'll see a list of previous messages. Select one to rewind the conversation to that point. This is like an undo for your chat.

### Branching
Use `/branch` to fork the current conversation. Both branches keep the full history up to that point, but you can take them in different directions. Opens in a new tab.

### Resume
When you close Claude Code and reopen it, you can resume your last conversation:
```bash
claude --resume
```

## Slash Commands

Type `/` to see all available commands. Key ones:

| Command | What It Does |
|---------|-------------|
| `/help` | Show help |
| `/memory` | View/manage Claude's memory for this project |
| `/compact` | Compress the conversation to save context |
| `/branch` | Fork the conversation into a new tab |
| `/remote-control` or `/rc` | Start remote control (use from phone) |
| `/teleport` or `/tp` | Push session to claude.ai web |

## Skills

Skills are like custom slash commands. They're defined as markdown files with instructions that Claude follows. You can install community skills or write your own. Invoke with `/skill-name`.

Two useful starter skills:

### /yolo
Puts Claude into auto-approve mode for file ops, git, dev tools, and MCP calls. Only asks permission for dangerous stuff like `rm -rf` or `sudo`.

### /safe
Opposite of YOLO. Claude asks permission for everything.

## Tips for Getting Started

1. **Be specific.** "Build me a website" is too vague. "Create an index.html with a header, nav, and footer using Tailwind CSS" is better.
2. **Use Shift+Enter for multi-line prompts.** Separate your thoughts with line breaks. Use `---` (three dashes) to visually separate different instructions.
3. **Let Claude read before you ask it to write.** Say "read the setup-checklist.md and then help me install anything that's missing."
4. **Don't be afraid to course-correct.** If Claude is going the wrong direction, just tell it. "Stop. That's not what I meant. I want X instead."
5. **Use plan mode for learning.** Switch to plan mode and ask Claude to explain what it would do before actually doing it.

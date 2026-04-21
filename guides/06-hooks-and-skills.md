# Hooks and Skills

## Hooks -- Automatic Actions

Hooks are shell commands or scripts that run automatically at specific points in Claude Code's lifecycle. Think of them like triggers.

### Hook Types

| Type | What It Does |
|------|-------------|
| `command` | Runs a shell command |
| `http` | POSTs to a URL (webhooks) |
| `prompt` | Sends a one-shot prompt to an LLM |
| `agent` | Spawns a multi-turn sub-agent |

### Lifecycle Events

| Event | When It Fires |
|-------|--------------|
| `SessionStart` | When you launch Claude Code |
| `PreToolUse` | Before Claude runs a tool (can block it) |
| `PostToolUse` | After a tool runs successfully |
| `PostToolUseFailure` | After a tool fails |
| `Stop` | When Claude finishes a response |
| `WorktreeCreate` | When creating a git worktree |
| `WorktreeRemove` | When removing a git worktree |

### Example: Auto-format After File Edits

Add to `~/.claude/settings.json`:
```json
"hooks": {
  "PostToolUse": [
    {
      "matcher": "Edit|Write",
      "hooks": [
        {
          "type": "command",
          "command": "npx prettier --write $FILE_PATH",
          "timeout": 10
        }
      ]
    }
  ]
}
```

### Example: Voice Feedback (Text-to-Speech)

Tyler has a hook that makes Claude speak responses out loud using ElevenLabs TTS with celebrity soundboard clips. This runs as a Stop hook. It's optional but fun. Ask Tyler if you want to set this up.

### Example: Notification When Done

```json
"hooks": {
  "Stop": [
    {
      "hooks": [
        {
          "type": "command",
          "command": "osascript -e 'display notification \"Claude is done!\" with title \"Claude Code\"'",
          "timeout": 5
        }
      ]
    }
  ]
}
```

## Skills -- Custom Slash Commands

Skills are reusable prompts that Claude follows when you invoke them with `/skill-name`.

### Where Skills Live
- Global: `~/.claude/commands/skill-name.md`
- Per-project: `.claude/commands/skill-name.md` (in your repo)

### Creating a Skill

Create a markdown file with instructions:

```bash
mkdir -p ~/.claude/commands
```

Example -- `/explain` skill:
```markdown
# ~/.claude/commands/explain.md

Read the file or code the user is asking about. Explain it in plain English as if talking to someone who is new to programming. Use analogies. Don't use jargon without defining it first.
```

Now typing `/explain` in Claude Code activates those instructions.

### Useful Starter Skills

**`/yolo`** -- Auto-approve mode. Claude stops asking permission for safe operations.

**`/safe`** -- Opposite. Claude asks permission for everything.

**`/commit`** -- Smart git commit. Claude analyzes your changes and writes a good commit message.

### Installing Skills from the Community

Claude Code has a `/plugin` system with 9,000+ community plugins that can include skills, MCP servers, and more. Browse and install with the `/plugin` command.

## Dangerously Skip Permissions

This is a CLI flag (not a skill) that runs Claude with zero permission prompts:

```bash
claude --dangerously-skip-permissions
```

**When to use it:** Automated pipelines, sandboxed environments, or when you fully trust what Claude is doing.

**When NOT to use it:** Day-to-day work on your main machine. One wrong command and Claude could delete files or expose data.

**Safer alternative:** Combine it with an AllowedTools whitelist in your settings so Claude can only use pre-approved tools even in autonomous mode.

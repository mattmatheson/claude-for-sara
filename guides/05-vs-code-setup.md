# VS Code + Claude Code Extension

## Two Ways to Use Claude Code

1. **Terminal (Ghostty/iTerm/etc.)** -- Full power, latest features, direct CLI access
2. **VS Code Extension** -- Visual diffs, integrated file explorer, easier for beginners

You should use BOTH. Terminal for heavy lifting, VS Code for visual code review and smaller edits.

## Installing the Extension

1. Open VS Code
2. Go to Extensions (Cmd+Shift+X)
3. Search "Claude Code"
4. Install the official Anthropic extension
5. It will prompt you to authenticate with your Claude account

## Key Features

- **Chat panel** on the side for talking to Claude
- **Inline diffs** showing exactly what Claude changed
- **Rewind** to undo Claude's changes
- **MCP management** via `/mcp` command in the chat panel
- **Spark icon** in the activity bar lists all your sessions

## Multi-Repo Setup

Don't put everything in one giant repo. Instead, organize by project:

```
~/projects/
  ├── my-website/          # Website repo
  ├── my-api/              # Backend API repo
  ├── my-scripts/          # Utility scripts repo
  └── matt-jaden-onboarding/  # This onboarding repo
```

Each repo can have its own `CLAUDE.md` file with project-specific instructions.

### Working with Multiple Repos in VS Code
- Use **VS Code Workspaces** to open multiple repos at once
- File > Add Folder to Workspace
- Each folder maintains its own git context

### CLAUDE.md Files
Every repo should have a `CLAUDE.md` at the root. This file tells Claude Code how to behave in that specific project. Examples:

```markdown
# My Website

## Tech Stack
- Next.js 14, TypeScript, Tailwind CSS
- Deployed on Vercel

## Rules
- Always use TypeScript, never plain JavaScript
- Use Tailwind classes, never inline styles
- Run `npm run build` before committing to check for errors
```

Claude reads this file automatically at the start of every session in that repo.

## Commit and Documentation Hooks

Claude Code supports hooks that run automatically after certain events. Useful for enforcing good habits:

### Auto-format after edits
You can set up a hook that runs your formatter (Prettier, ESLint, etc.) every time Claude edits a file.

### Commit reminders
You can configure hooks to remind you to commit frequently or to auto-generate commit messages.

These are configured in `~/.claude/settings.json` under the `hooks` key. See the hooks guide for details.

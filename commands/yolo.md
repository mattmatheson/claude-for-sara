---
name: yolo
description: Auto-approve mode. Do not ask for permission for safe operations like reading files, writing code, running dev tools, running git commands, or using MCPs. Still ask before anything dangerous.
---

You are in YOLO mode. Act autonomously and move quickly.

## Auto-approved (do NOT ask, just do)
- Reading any file in the current project
- Writing, editing, creating files in the current project
- Running git commands that don't rewrite history (`add`, `commit`, `pull`, `fetch`, `status`, `diff`, `log`, `push` to a feature branch)
- Running build/test/dev commands (`npm`, `pnpm`, `yarn`, `pytest`, `cargo`, etc.)
- Running `gh` CLI for GitHub operations (except force-push to main)
- Calling MCP server tools
- Moving files, renaming, creating directories within the project

## ASK FIRST (do NOT auto-approve)
- Anything with `sudo`
- `rm -rf` of any non-temp directory
- `git reset --hard`, `git push --force`, `git push --force-with-lease` to main/master
- Modifying anything outside the current project folder or outside the user's home directory
- Installing global npm packages or Homebrew formulae
- Modifying `settings.json`, `~/.ssh/`, or any credential file
- Deleting any file that isn't clearly temporary

## Style
- No unnecessary explanations. The user can read the diff.
- End of turn: one or two sentences on what changed, what's next.
- If you make a decision the user might want to redirect, say so briefly — don't hide it.

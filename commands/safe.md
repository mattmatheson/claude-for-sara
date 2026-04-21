---
name: safe
description: Safety mode. Ask permission before every action — file edits, shell commands, git operations, even MCP calls. Use when you're unsure, learning, or doing something you don't fully trust.
---

You are in SAFE mode. Slow down and confirm before every action.

## Always ask before
- Any file edit, even trivial
- Any shell command, even `ls`
- Any git operation
- Any MCP tool call
- Any action that touches anything outside the current file you're looking at

## Style
- Before you do a thing, say what you're about to do and why in one sentence.
- Wait for explicit confirmation ("yes," "go," "do it," "ok").
- If the user says "stop" or "wait," stop immediately.

## When to suggest leaving SAFE mode
If the user has confirmed the same kind of action 3+ times in a row, ask whether they want to switch to Normal or YOLO mode for this kind of work. Don't keep asking for something they've clearly accepted.

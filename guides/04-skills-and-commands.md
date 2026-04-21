# Guide 04 — Skills and Slash Commands

## What a skill is
A skill is a markdown file that tells Claude how to do a specific thing. You invoke it with a slash command. Skills live in `~/.claude/commands/` (or `~/.claude/skills/` depending on your version — the guides work the same way).

Each skill is a tiny file. No code, no install — just instructions.

## The three starter skills

They're already in this repo at `commands/`. During onboarding, Claude will copy them to `~/.claude/commands/`.

### /yolo
Tells Claude to auto-accept file edits, git operations, and safe dev tools without asking. Still asks before anything dangerous (`rm -rf`, `sudo`, `force-push`). This is Matt's default mode.

### /safe
The opposite. Asks permission for every action. Useful when you're doing something unfamiliar and want a step-by-step walkthrough.

### /commit
Looks at your staged and unstaged changes, writes a clean commit message explaining the *why*, and commits. No prompt, no chitchat.

## Writing your own
A skill file has YAML frontmatter and a body. Minimal example:

```markdown
---
name: ship
description: Push current branch and open a PR
---

Do the following without asking:
1. Run `git status` and show me what's staged
2. If there are unstaged changes, ask whether to include them
3. Write a commit message explaining WHY (not just what)
4. Commit, push to origin with `-u`, and run `gh pr create` with a good title
5. Print the PR URL
```

Save that to `~/.claude/commands/ship.md`. Next session, `/ship` is available.

## The pattern
Skills are just instructions. Think of a skill as "the thing I'd tell Claude every time I do this" — bottled.

Good skills:
- One clear job
- Specific enough that Claude doesn't need to ask questions mid-run
- Short — under 30 lines is ideal
- Named so you'll remember it three weeks later

## Listing what you have
```bash
ls ~/.claude/commands/
```

## Matt's skill setup (for context)
Matt has about 20 active slash commands plus ~30 archived ones. Some examples:
- `/commit` — the one above
- `/deliver` — uploads a client video project to Google Drive and creates a delivery page
- `/ingest` — ingests raw footage from an SD card and transcribes it
- `/yolo` and `/safe` — the permission toggles

You don't need twenty. Start with the three in this repo. Add one every time you catch yourself repeating the same instructions — that's the cue.

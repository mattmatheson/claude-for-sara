# Guide 03 — Memory and CLAUDE.md

## The difference
- **CLAUDE.md** — instructions loaded at the start of every session. Fixed content you wrote. Think "system prompt for this folder."
- **Memory** — markdown files Claude writes and updates itself over time. Living knowledge about you, your projects, your feedback.

You want both.

## CLAUDE.md

### Global (everywhere)
`~/.claude/CLAUDE.md` applies to every session on your Mac. Put things like your name, your tone preferences, your hard rules.

### Per-folder
`./CLAUDE.md` at the root of a project applies only in that folder. Put project-specific rules here — the stack, the conventions, the deploy process.

### What to put in it
- Who you are (name, role, location)
- How you want Claude to talk to you (terse vs. verbose, emoji or no, question tolerance)
- Safety rules ("never force-push to main", "never commit .env files")
- Your workflow (how you use git, what editor, what tools)
- Ongoing projects Claude should know about

Keep it under ~200 lines. Longer files take more context and Claude starts skimming.

The template in `configs/starter-claude.md` is a good base.

## Memory

### Where it lives
`~/.claude/projects/{project-path}/memory/` — one folder per project. Inside, each memory is its own markdown file with a little frontmatter.

The folder gets created automatically the first time Claude saves a memory.

### What gets saved
Claude decides, but it learns from you. The auto-memory system (already built in) saves four kinds of memories:

- **User** — who you are, your role, your preferences
- **Feedback** — rules you've set ("don't do X", "always do Y"), usually with a reason
- **Project** — ongoing work, deadlines, decisions, status
- **Reference** — pointers to external stuff ("bugs live in Linear project X")

### What doesn't get saved
Code patterns, git history, debugging fixes, ephemeral task state. Those are all already in the repo or `git log` — memory is for the stuff that isn't.

### Seeing your memory
```bash
cat ~/.claude/projects/-Users-YOUR_USERNAME-some-project/memory/MEMORY.md
```
`MEMORY.md` is an index pointing to each individual memory file. Claude reads the index at session start and pulls in whatever looks relevant.

### Editing your memory
Just open the files. They're plain markdown. Delete ones that are wrong, edit ones that drifted, add ones you want Claude to remember. Next session picks up the changes.

## A tiny exercise
- Start a session in your home directory
- Tell Claude three things: your name, your role, and one preference ("no emoji in chat")
- Quit (`Ctrl+C`)
- Start a new session
- Ask "what do you know about me?"

If memory is working, it'll tell you those three things without you repeating yourself. That's the whole magic.

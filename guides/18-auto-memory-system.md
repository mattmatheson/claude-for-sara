# Guide 18 -- The Auto-Memory System

## The memory you actually use every day

There are two memory systems in Claude Code. Guide 02 briefly mentions both. This guide is the deep dive on the one you'll interact with 100x more than the other: the built-in file-based auto-memory.

(The other one -- the MCP knowledge-graph -- is useful but manual. Skip to the end for when to use it.)

## How it works

Claude Code maintains a memory folder per project, at:

```
~/.claude/projects/{path-encoded-folder}/memory/
```

The path encoding is just the folder path with slashes turned into dashes. So `~/my-project` becomes `-Users-YOUR_USERNAME-my-project`.

Inside that folder:

- **MEMORY.md** -- an index, always loaded at session start. Must stay under 200 lines.
- **Individual memory files** -- one markdown file per saved memory, with YAML frontmatter.

Claude reads MEMORY.md at the start of every session. When a memory looks relevant, Claude opens that specific file.

## The four memory types

Claude classifies each memory as one of four types. The classifications come from the system prompt that ships with Claude Code -- you don't configure them.

### 1. User
Who you are, what you do, how you like to work. Things that tailor Claude's behavior to you specifically.

Example: *"Sara prefers terse responses, no emoji, works primarily on documentary projects."*

### 2. Feedback
Rules you've set. What to do, what NOT to do. These are the most important because they stop Claude from repeating mistakes.

Example: *"Never batch-read images in a single tool call -- it bricks the session with unrecoverable API errors. Why: learned from Matt's incident 2026-02. How to apply: always read images sequentially, one at a time."*

Each feedback memory has a **Why:** line (the reason) and a **How to apply:** line (when it kicks in). That structure lets future-Claude judge edge cases instead of blindly applying the rule.

### 3. Project
Status, deadlines, decisions, ongoing initiatives. Things that change relatively fast.

Example: *"IRS tax prep -- CPA is Danielle at MaxxTax, Drive folder shared, deadline April 15. Why: Matt is behind on 1099s, need to sort by year. How to apply: any question about taxes or 1099s, this is the live context."*

### 4. Reference
Pointers to external systems. Where bugs are tracked, where notes live, which Linear project to check.

Example: *"All personal knowledge lives in ~/Cortex/ -- check there first before asking Matt."*

## What NOT to save

Claude has strict rules on this, and you should too:

- **Code patterns, conventions, file paths** -- read the repo.
- **Git history** -- run `git log`.
- **Debugging fixes** -- the fix is in the commit; the reasoning is in the commit message.
- **Ephemeral state** -- in-progress work, task details for the current conversation.

Even if you tell Claude "save this to memory," if it's one of the above, it shouldn't. Tell it to push back. Ephemeral stuff belongs in TODOs or plans, not memory.

## When memories get written

Three moments:

1. **Course-correction** -- you tell Claude "don't do that" or "stop summarizing every response." Claude saves a feedback memory.
2. **Confirmation** -- you say "yes exactly, that was the right call" on a judgment call. Claude saves a feedback memory marking the choice as validated.
3. **You ask** -- "remember that my CPA is Danielle." Claude saves it as whichever type fits.

Watch for the quiet confirmations. They're the easiest to miss and the most valuable -- without them, Claude only learns from mistakes and drifts cautious.

## Editing your memory

It's just markdown. Open any memory file in your editor and change it. Delete files that are wrong. Trim MEMORY.md if it's creeping past 200 lines (entries after that get truncated).

```bash
# See your index
cat ~/.claude/projects/-Users-YOUR_USERNAME-some-project/memory/MEMORY.md

# Edit a specific memory
code ~/.claude/projects/-Users-YOUR_USERNAME-some-project/memory/feedback_no_batch_image_read.md
```

## The exercise Matt ran

Try this. In any folder:

```bash
claude
```

Tell Claude three things:
1. Your name and what you do
2. One rule ("never ask me to confirm file edits")
3. One thing you're working on

Quit. Start a new session. Ask: "what do you know about me?"

If memory is set up right, you get all three back. That's the whole magic loop.

## When to use the MCP knowledge-graph instead

The MCP knowledge-graph (guide 02) is a separate, manual system. Use it when:

- You have structured entity/relationship data -- who works on what, what depends on what
- You want multiple AI CLIs (Cursor, Codex, Gemini) to share memory
- You want one global memory across ALL projects, not per-project

The file-based system is the right default. Reach for the knowledge-graph only when you need cross-tool or cross-project persistence.

## Matt's current memory footprint

For reference -- roughly what Matt has on his machine today:

- **MEMORY.md** -- the index, around 40 entries
- **~50 user/feedback/project/reference files** totaling under 500 lines
- **Zero code-pattern memories** -- all that stuff lives in repos and CLAUDE.md files
- **Most-valuable memories** are feedback ones with a Why explaining a past incident

Curate ruthlessly. An out-of-date memory is worse than no memory -- Claude will trust it.

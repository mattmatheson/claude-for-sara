# Guide 05 — Obsidian and the Knowledge-Vault Pattern

This is optional. Skip if you don't want a big separate note-vault — Claude's memory system alone is enough for most people.

## The idea
Memory is great for small facts — "my name is Sara, I like terse responses." But for long-form thinking — project notes, research, meeting transcripts, journals — a single big vault is better.

Matt's vault is called **Cortex**. It lives at `~/Cortex/` as a plain folder of markdown files. Obsidian is just a nice reader on top. Claude reads the same files — it doesn't need Obsidian to be running.

## What lives in a vault
Matt's structure, roughly:
```
~/Cortex/
├── CLAUDE.md           Instructions for Claude when working in the vault
├── Sessions/           Per-day session notes
├── Projects/           One folder per long-running project
├── People/             Notes on collaborators, clients, friends
├── Reference/          Articles, docs, things worth re-reading
└── Inbox/              Where new unsorted notes land
```

## How Claude uses it
When Matt wants to capture something, he just says "add this to Cortex" and Claude decides where it fits (Inbox if unsure), writes the note, and links it from an index.

When Matt asks a research question, Claude searches the vault first before going to the web — it's faster and more personal.

## Setting up your own
1. Install Obsidian: `brew install --cask obsidian`
2. Make a folder: `mkdir -p ~/Vault/Inbox ~/Vault/Projects`
3. Open Obsidian, "Open folder as vault," point it at `~/Vault`
4. Write a `~/Vault/CLAUDE.md` that tells Claude what each folder is for
5. Try it: `cd ~/Vault && claude`, then "add a note about [something you're thinking about]"

## The one rule
Don't treat the vault as a to-do list. Use Claude's tasks or a real todo app for that. The vault is for notes, thinking, and reference. Task management dies fast if you mix it in.

## When to start
Honestly, after a month of using Claude Code. Memory will get you far. You'll feel the limit when you have a long-running project with lots of context — that's the cue to spin up a vault.

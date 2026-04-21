# Obsidian -- Your Local Knowledge Base

## What Is Obsidian?

Obsidian is a note-taking and knowledge management app that stores everything as plain markdown files on your computer. Nothing goes to the cloud (unless you choose to sync it). It's like having a personal wiki that only lives on your machine.

**Why it matters for AI workflows:**
- All your notes are local markdown files -- Claude Code can read and write to them directly
- You can build a personal knowledge base that Claude references instantly
- It's free for personal use
- Your data stays on your machine (privacy-first)
- The plugin ecosystem is massive

## How It's Different From Other Note Apps

| App | Where Data Lives | Format | AI-Friendly? |
|-----|-----------------|--------|-------------|
| **Obsidian** | Your computer (local files) | Plain markdown (.md) | Extremely -- Claude reads .md natively |
| Notion | Their cloud servers | Proprietary database | Needs API/MCP to access |
| Apple Notes | iCloud | Proprietary format | Hard for AI to access |
| Google Docs | Google cloud | Proprietary format | Needs API to access |
| Evernote | Their cloud servers | Proprietary format | Hard for AI to access |

The killer advantage: since Obsidian notes are just `.md` files in a folder on your computer, Claude Code can read, write, search, and organize them with zero setup. No API keys, no MCP server, no authentication. Just point Claude at your vault folder.

## Installing Obsidian

```bash
brew install --cask obsidian
```

Or download from https://obsidian.md

## Setting Up Your Vault

A "vault" is just a folder where your notes live. When you first open Obsidian, it asks you to create or open a vault.

**Recommended location:**
```
~/Documents/Obsidian/
```

Or if you want Claude Code to easily access it from any project:
```
~/obsidian-vault/
```

### Vault Structure for AI Workflows

```
~/obsidian-vault/
  ├── daily/              # Daily notes, journal, standup logs
  ├── projects/           # One folder per active project
  │   ├── project-alpha/
  │   └── project-beta/
  ├── knowledge-base/     # Reference material, scraped docs, research
  │   ├── apis/           # API documentation (from Firecrawl)
  │   ├── tools/          # Tool guides and cheat sheets
  │   └── industry/       # Industry-specific reference material
  ├── meetings/           # Meeting notes and transcripts
  ├── templates/          # Reusable note templates
  └── inbox/              # Quick capture, unsorted notes
```

## Using Obsidian with Claude Code

### Read Your Notes
```
Read my Obsidian vault at ~/obsidian-vault/ and summarize what I've been
working on this week based on my daily notes.
```

### Write Notes from Research
```
Research the Tennessee building code requirements for barndominiums.
Save your findings as a well-organized note in
~/obsidian-vault/knowledge-base/industry/tn-barndo-codes.md
```

### Create Meeting Notes
```
Read the Granola transcript for today's meeting.
Create a clean meeting note in ~/obsidian-vault/meetings/
with attendees, decisions, action items, and key quotes.
```

### Build a Knowledge Base from Scraped Content
```
Use Firecrawl to scrape the Buildertrend API documentation.
Save each section as a separate note in
~/obsidian-vault/knowledge-base/apis/buildertrend/
with proper markdown formatting and internal links.
```

## Key Obsidian Features

### Internal Links
Link notes together with `[[double brackets]]`:
```markdown
This project uses the [[Buildertrend API]] for scheduling
and integrates with [[QuickBooks]] for invoicing.
```

Clicking the link jumps to that note. This creates a web of connected knowledge.

### Graph View
Obsidian can visualize all your notes and their connections as an interactive graph. It's like seeing your brain mapped out. Great for spotting patterns and connections you didn't know existed.

### Daily Notes
Set up a daily note template that auto-creates a new note each day. Use it for:
- Morning standup (what you're working on)
- Quick capture throughout the day
- End-of-day reflection

### Templates
Create reusable templates for common note types:
- Meeting notes template
- Project brief template
- API documentation template
- Client info template

### Community Plugins
Obsidian has 1,000+ community plugins. A few relevant ones:
- **Dataview** -- Query your notes like a database
- **Templater** -- Advanced templates with dynamic content
- **Git** -- Auto-backup your vault to GitHub
- **Tasks** -- Track to-dos across all notes
- **Calendar** -- Visual calendar view of daily notes

## Syncing Your Vault Across Devices

### Option 1: iCloud Drive (easiest for Mac)
Put your vault folder in iCloud Drive. Any Mac signed into the same iCloud syncs automatically.
```bash
# Create vault in iCloud Drive
mkdir -p ~/Library/Mobile\ Documents/com~apple~CloudDocs/obsidian-vault
```

### Option 2: Git (best for Claude Code integration)
Turn your vault into a git repo. Claude can commit and push your notes.
```bash
cd ~/obsidian-vault
git init
git remote add origin https://github.com/yourusername/obsidian-vault.git
```

### Option 3: Obsidian Sync (official, paid)
$4/month, end-to-end encrypted, works on all platforms including iOS.

## Obsidian vs. Raw Markdown Folders

You don't NEED Obsidian to use markdown notes with Claude. A plain folder of `.md` files works fine. Obsidian adds:
- A nice visual editor
- Graph view for seeing connections
- Search across all notes
- Plugin ecosystem
- Templates and daily notes
- Mobile app for reading on the go

If you just want Claude to have a knowledge base, a plain folder works. If you also want to browse, edit, and visualize your notes yourself, Obsidian is worth it.

## Getting Started -- 5 Minute Setup

1. `brew install --cask obsidian`
2. Open Obsidian, create a new vault at `~/obsidian-vault/`
3. Create your first note: "Hello World"
4. Tell Claude: `Set up my Obsidian vault at ~/obsidian-vault/ with folders for daily notes, projects, knowledge-base, meetings, and templates. Create a basic daily note template.`
5. Start using it.

# Claude for Sara

Hey Sara — this is your onboarding repo. It's a starter kit for getting Claude Code set up on your Mac the way Matt has his, plus a set of guides that go deeper than the article he sent you.

## How to use this repo

1. Clone it:
   ```bash
   cd ~
   git clone https://github.com/mattmatheson/claude-for-sara.git
   cd claude-for-sara
   ```
2. Start Claude Code in this folder:
   ```bash
   claude
   ```
3. Say `start onboarding me` and Claude will walk you through the guides one by one.

The repo has a `CLAUDE.md` that tells Claude how to onboard you, so you don't have to manage the process yourself — just talk to it.

## What's in here

```
.
├── CLAUDE.md                      Instructions for your Claude Code agent
├── README.md                      This file
├── setup-checklist.md             Quick checklist of tools to install
├── verify.sh                      Script that checks what you have installed
├── guides/
│   ├── 01-claude-code-basics.md   Shortcuts, permission modes, slash commands
│   ├── 02-mcp-servers.md          The superpowers — what they are, how to add them
│   ├── 03-memory-and-claude-md.md How Claude remembers you across sessions
│   ├── 04-skills-and-commands.md  Writing your own slash commands
│   ├── 05-obsidian-and-cortex.md  The knowledge-vault pattern Matt uses
│   └── 06-going-deeper.md         What else is possible once you're comfortable
├── configs/
│   ├── starter-settings.json      MCP server config template
│   ├── starter-claude.md          A CLAUDE.md template for your own machine
│   └── get-to-know-you.md         A little questionnaire Claude will use to personalize your setup
└── commands/
    ├── yolo.md                    Auto-accept mode skill
    ├── safe.md                    Ask-permission-for-everything skill
    └── commit.md                  Smart git commit skill
```

## Phases at a glance

- **Phase 1** — Install Homebrew, Node, Git, GitHub CLI, Claude Code
- **Phase 2** — Write your first CLAUDE.md, set up memory, meet the permission modes
- **Phase 3** — Add your first MCP servers (sequential-thinking, context7)
- **Phase 4** — Install the three starter skills (`/yolo`, `/safe`, `/commit`)
- **Phase 5** — Optional deeper stuff: Obsidian vault, Gmail MCP, voice TTS

You don't have to do all five. Get through Phase 3 and you're already well past what most people ever touch.

— Matt

# Setup Checklist

Run `./verify.sh` first — it'll tell you which of these you already have.

## Required
- [ ] **Homebrew** — `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`
- [ ] **Node.js** — `brew install node`
- [ ] **Git** — `brew install git`
- [ ] **GitHub CLI** — `brew install gh` then `gh auth login`
- [ ] **Claude Code** — `npm install -g @anthropic-ai/claude-code`

## Recommended
- [ ] **VS Code** — `brew install --cask visual-studio-code` (Claude has a nice VS Code extension too)
- [ ] **Ghostty** (nicer terminal) — `brew install --cask ghostty`
- [ ] **Obsidian** — `brew install --cask obsidian` (only if you want to try the knowledge-vault pattern in guide 05)

## Optional, deeper
- [ ] **Docker Desktop** — `brew install --cask docker` (only needed if you want to run n8n locally)
- [ ] **Ollama** — `brew install ollama` (local small models for triage — totally optional)
- [ ] **1Password CLI** — `brew install --cask 1password-cli` (secrets management when you're ready)

## Verify
After each install, run `./verify.sh` again to confirm the new tool is picked up.

## First-run checks
- [ ] `claude --version` returns a version number
- [ ] `gh auth status` shows you logged in
- [ ] `claude` starts, authenticates, and opens a session

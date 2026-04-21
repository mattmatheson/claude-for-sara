#!/bin/bash
echo "=== Dev Environment Check ==="
echo ""
echo "Homebrew:    $(brew --version 2>/dev/null | head -1 || echo 'NOT INSTALLED')"
echo "Node.js:     $(node --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "npm:         $(npm --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "Git:         $(git --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "GitHub CLI:  $(gh --version 2>/dev/null | head -1 || echo 'NOT INSTALLED')"
echo "Claude Code: $(claude --version 2>/dev/null || echo 'NOT INSTALLED')"
echo ""
echo "Optional tools:"
echo "VS Code:     $(code --version 2>/dev/null | head -1 || echo 'not installed (optional)')"
echo "Docker:      $(docker --version 2>/dev/null || echo 'not installed (optional)')"
echo "Ollama:      $(ollama --version 2>/dev/null || echo 'not installed (optional)')"
echo "op (1Pass):  $(op --version 2>/dev/null || echo 'not installed (optional)')"
echo ""
echo "=== GitHub Auth ==="
gh auth status 2>&1 || echo "Run 'gh auth login' to sign in"
echo ""
echo "=== Claude Config ==="
if [ -f "$HOME/.claude/CLAUDE.md" ]; then
    echo "Global CLAUDE.md:    EXISTS ($(wc -l < "$HOME/.claude/CLAUDE.md") lines)"
else
    echo "Global CLAUDE.md:    NOT YET — we'll create one in onboarding"
fi
if [ -f "$HOME/.claude/settings.json" ]; then
    echo "settings.json:       EXISTS"
else
    echo "settings.json:       NOT YET — we'll create one in onboarding"
fi
if [ -d "$HOME/.claude/commands" ]; then
    cmd_count=$(find "$HOME/.claude/commands" -name "*.md" | wc -l | tr -d ' ')
    echo "Custom commands:     $cmd_count installed"
else
    echo "Custom commands:     none yet"
fi

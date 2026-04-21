#!/bin/bash
echo "=== Dev Environment Check ==="
echo ""
echo "Homebrew:    $(brew --version 2>/dev/null | head -1 || echo 'NOT INSTALLED')"
echo "Node.js:     $(node --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "npm:         $(npm --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "Git:         $(git --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "GitHub CLI:  $(gh --version 2>/dev/null | head -1 || echo 'NOT INSTALLED')"
echo "Python 3:    $(python3 --version 2>/dev/null || echo 'NOT INSTALLED')"
echo "Claude Code: $(claude --version 2>/dev/null || echo 'NOT INSTALLED')"
echo ""
echo "=== Optional tools ==="
echo "VS Code:     $(code --version 2>/dev/null | head -1 || echo 'not installed (optional)')"
echo "Docker:      $(docker --version 2>/dev/null || echo 'not installed (optional)')"
echo "Ollama:      $(ollama --version 2>/dev/null || echo 'not installed (optional)')"
echo "op (1Pass):  $(op --version 2>/dev/null || echo 'not installed (optional)')"
echo "Tailscale:   $(tailscale version 2>/dev/null | head -1 || echo 'not installed (optional)')"
echo "Obsidian:    $([ -d /Applications/Obsidian.app ] && echo 'installed' || echo 'not installed (optional)')"
echo ""
echo "=== GitHub Auth ==="
gh auth status 2>&1 || echo "Run 'gh auth login' to sign in"
echo ""
echo "=== Claude Config ==="
if [ -f "$HOME/.claude/CLAUDE.md" ]; then
    echo "Global CLAUDE.md:    EXISTS ($(wc -l < "$HOME/.claude/CLAUDE.md") lines)"
else
    echo "Global CLAUDE.md:    NOT YET — we'll create one in Phase 2"
fi
if [ -f "$HOME/.claude/settings.json" ]; then
    echo "settings.json:       EXISTS"
    if command -v jq >/dev/null 2>&1; then
        mcp_count=$(jq -r '.mcpServers | keys | length' "$HOME/.claude/settings.json" 2>/dev/null || echo "?")
        echo "MCP servers:         $mcp_count configured"
    fi
else
    echo "settings.json:       NOT YET — we'll create one in Phase 3"
fi
if [ -d "$HOME/.claude/commands" ]; then
    cmd_count=$(find "$HOME/.claude/commands" -name "*.md" | wc -l | tr -d ' ')
    echo "Custom commands:     $cmd_count installed"
else
    echo "Custom commands:     none yet"
fi
if [ -d "$HOME/.claude/skills" ]; then
    skill_count=$(find "$HOME/.claude/skills" -maxdepth 2 -name "*.md" | wc -l | tr -d ' ')
    echo "Custom skills:       $skill_count installed"
else
    echo "Custom skills:       none yet"
fi
if [ -f "$HOME/.claude/hooks/tts-stop.py" ]; then
    echo "Voice TTS hook:      INSTALLED"
else
    echo "Voice TTS hook:      not set up (guide 14)"
fi
echo ""
echo "=== Memory ==="
mem_count=$(find "$HOME/.claude/projects" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
echo "Memory files across all projects: $mem_count"

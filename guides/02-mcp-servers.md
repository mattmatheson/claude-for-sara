# MCP Servers -- Superpowers for Claude Code

## What Are MCP Servers?

MCP (Model Context Protocol) servers are plugins that give Claude Code additional capabilities beyond its built-in tools. Think of them like extensions or add-ons. Each one connects Claude to a different service or gives it a new ability.

When you add an MCP server, Claude gets new tools it can use. For example, the Slack MCP server gives Claude tools like `slack_post_message`, `slack_list_channels`, etc.

## Where MCP Configs Live

Your MCP server configurations go in `~/.claude/settings.json` under the `mcpServers` key. Claude Code reads this file at startup and connects to all configured servers.

## Free MCP Servers (No API Keys Needed)

These run locally on your machine. No accounts, no costs, no API keys.

### Sequential Thinking
Makes Claude's reasoning visible step-by-step. Great for debugging and complex decisions.

Add to your `~/.claude/settings.json` under `mcpServers`:
```json
"sequential-thinking": {
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
}
```

### Memory (Knowledge Graph)
Gives Claude a persistent knowledge graph that survives across sessions. Claude can store entities, relationships, and observations. This is different from the built-in auto-memory (see comparison below).

```json
"memory": {
  "command": "npx",
  "args": ["-y", "mcp-knowledge-graph", "--memory-path", "/Users/YOUR_USERNAME/.claude/memory/knowledge-graph.jsonl"]
}
```
Replace `YOUR_USERNAME` with your macOS username.

### Time
Gives Claude awareness of the current time and timezone conversion.

```json
"time": {
  "command": "python3",
  "args": ["-m", "mcp_server_time", "--local-timezone=America/Chicago"]
}
```
Requires Python 3 and the mcp-server-time package:
```bash
pip3 install mcp-server-time
```

### Context7
Pulls up-to-date documentation for any library or framework directly into Claude's context. Extremely useful when coding.

```json
"context7": {
  "command": "npx",
  "args": ["-y", "@upstash/context7-mcp"]
}
```

### Playwright (Browser Automation)
Claude can control a browser -- navigate pages, click buttons, fill forms, take screenshots.

```bash
npm install -g playwright-mcp
npx playwright install chromium
```

```json
"playwright": {
  "command": "playwright-mcp",
  "args": []
}
```

### Chrome DevTools
Claude can inspect running web pages, monitor network requests, run JavaScript, take screenshots, run Lighthouse audits.

```json
"chrome-devtools": {
  "command": "npx",
  "args": ["chrome-devtools-mcp@latest", "--isolated=true"]
}
```

## MCP Servers That Need API Keys

These connect to external services. You'll need accounts and API keys.

### Exa (Web Search)
Powerful web search, research papers, company research, LinkedIn search, competitor analysis. Get an API key at https://exa.ai

### Notion
Full read/write access to your Notion workspace. Create an integration at https://www.notion.so/my-integrations

### Slack
Read/post messages, list channels, react to messages. Requires a Slack app with bot token.

### Granola (Meeting Notes)
Pull transcripts and notes from your Granola meeting recordings.

### n8n (Workflow Automation)
Manage and trigger n8n workflows. Like Zapier but way more powerful and self-hostable.

**Important:** Never put API keys directly in your settings.json. Use 1Password CLI with `op://` references (covered in the secrets management guide).

## Built-in Auto-Memory vs. MCP Knowledge Graph

Claude Code has TWO memory systems. Here's how they compare:

### Built-in Auto-Memory (MEMORY.md)
- **Automatic.** Claude writes notes on its own as it works.
- **Always loaded.** First 200 lines of MEMORY.md are in context every session.
- **Human-readable.** Plain markdown files you can edit in any text editor.
- **Per-project.** Each git repo gets its own memory.
- **Claude Code only.** Other AI tools (Cursor, Codex, Gemini) can't access it.

### MCP Knowledge Graph
- **Manual.** Claude only writes to it when you ask or instruct it.
- **On-demand.** Nothing loads automatically. Claude must call tools to read it.
- **Structured.** Entities, relationships, and observations (not just text).
- **Global.** One knowledge graph shared across all projects.
- **Cross-agent.** Any MCP-compatible tool can read/write it (Cursor CLI, Codex CLI, Gemini CLI).

### Which Should You Use?
**Use both.** Auto-memory handles the day-to-day. The knowledge graph is useful if you:
- Use multiple AI CLI tools and want shared memory
- Need structured relationship data (who works on what, what depends on what)
- Want to sync memory across multiple machines (put the JSONL file in iCloud Drive)

### Syncing Memory Across Machines (iCloud Drive)
To share your knowledge graph across all your Macs:

```bash
# Move the memory file to iCloud Drive
mkdir -p ~/Library/Mobile\ Documents/com~apple~CloudDocs/claude-memory
mv ~/.claude/memory/knowledge-graph.jsonl ~/Library/Mobile\ Documents/com~apple~CloudDocs/claude-memory/

# Create a symlink back
ln -sf ~/Library/Mobile\ Documents/com~apple~CloudDocs/claude-memory/knowledge-graph.jsonl ~/.claude/memory/knowledge-graph.jsonl
```

Now any Mac signed into the same iCloud account will sync this file automatically.

## How to Install All Free MCP Servers at Once

Ask your Claude Code agent:
```
Read the file guides/02-mcp-servers.md and install all the free MCP servers listed there (sequential-thinking, memory, time, context7). Add them to my ~/.claude/settings.json file.
```

# Guide 02 — MCP Servers

## What MCP is
MCP (Model Context Protocol) is the way Claude Code plugs into outside tools. Each "MCP server" is a little program that exposes tools Claude can call — things like "read my Gmail," "drive a Chrome browser," "query a database," "fetch live documentation."

You add a few lines to `~/.claude/settings.json` and Claude gains those capabilities everywhere.

## The four Matt would start with

These are all free and work out of the box.

### sequential-thinking
Lets Claude think step-by-step on hard problems before acting. It's basically an internal scratchpad. Noticeable quality bump on anything involving reasoning.
```json
"sequential-thinking": {
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
}
```

### context7
Fetches live documentation for any library or framework. Training data is months out of date — context7 keeps your answers current.
```json
"context7": {
  "command": "npx",
  "args": ["-y", "@upstash/context7-mcp"]
}
```

### memory (knowledge-graph)
A persistent graph memory stored on disk. Facts, preferences, project details. Survives across sessions.
```json
"memory": {
  "command": "npx",
  "args": ["-y", "mcp-knowledge-graph", "--memory-path", "/Users/YOUR_USERNAME/.claude/memory/knowledge-graph.jsonl"]
}
```
Replace `YOUR_USERNAME` with your actual Mac username (run `whoami` to see it).

### chrome-devtools
Drives a Chrome browser. Claude can open pages, read content, fill forms, take screenshots, run JavaScript on the page. Great for scraping and testing.
```json
"chrome-devtools": {
  "command": "npx",
  "args": ["chrome-devtools-mcp@latest", "--isolated=true"]
}
```

## The full starter file
The four above are already bundled in `configs/starter-settings.json` in this repo. During onboarding, Claude will help you copy it to `~/.claude/settings.json` (merging with anything already there).

## After you add them
Restart Claude Code (`Ctrl+C` then `claude` again). MCP servers load on session start. You can confirm they loaded by typing `/mcp` — you'll see a list of connected servers.

## Where to find more
- https://github.com/modelcontextprotocol — the official Model Context Protocol org
- https://smithery.ai — a community registry of MCP servers
- https://github.com/punkpeye/awesome-mcp-servers — a curated list

Start with the four above. Add more when you have a specific need — not because they look cool.

## When Matt goes beyond
Matt also runs:
- **Gmail (personal)** — Anthropic's claude.ai Gmail connector, for reading and sending mail
- **Gmail (business)** — a separate MCP for his business email
- **Google Calendar** — creating and managing events

These require OAuth setup that's worth doing only once you're comfortable with the basics. Come back to it in a week or two.

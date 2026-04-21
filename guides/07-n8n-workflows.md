# n8n Workflow Automation

## What Is n8n?

n8n (pronounced "n-eight-n") is a workflow automation platform. Think Zapier or Make, but way more powerful and you can self-host it. It connects different services together and automates tasks between them.

Examples of what n8n can do:
- When you get an email, extract info and add it to a spreadsheet
- When a form is submitted, send a Slack message and create a task
- Every morning, pull your calendar events and send you a summary
- When someone mentions you on social media, log it and notify you

## Why n8n Instead of Zapier?

| Feature | n8n | Zapier |
|---------|-----|--------|
| Self-hostable | Yes (your own server) | No (cloud only) |
| Pricing | Free self-hosted, or cloud plans | Expensive at scale |
| Code nodes | Full JavaScript & Python | Limited |
| AI integration | Native AI nodes | Limited |
| Complexity | Can build anything | Simpler but limited |
| API access | Full API control | Limited |

## Hosting Options

### n8n Cloud (Easiest)
- Sign up at https://n8n.io
- Managed hosting, no setup required
- Good for getting started

### Self-Hosted on Hostinger VPS (Recommended for Power Users)
Tyler runs n8n on a Hostinger VPS. This gives you:
- Full control over your data
- No usage limits
- Custom domain with SSL
- Claude Code can manage your workflows via the n8n MCP server

Setting up a Hostinger VPS with n8n:
1. Get a VPS from Hostinger (~$10/month for a solid server)
2. Install Docker and Docker Compose
3. Deploy n8n with Traefik (reverse proxy for SSL)
4. Connect your domain
5. Install the n8n MCP server so Claude can manage workflows

This can all be set up by Claude Code. Ask it to help you provision the server.

## What You Can Automate

### Gmail Integration
- Read and categorize emails
- Draft and send responses
- Create email workflows (e.g., auto-reply to certain senders)

### Google Calendar
- Create events from natural language
- Find free time across calendars
- Send meeting reminders via Slack or iMessage

### Data Processing
- Scrape websites and structure the data
- Transform CSV/JSON files
- Sync data between services

### AI Workflows
- Run prompts through Claude/GPT and process results
- Build RAG (Retrieval Augmented Generation) pipelines
- Create AI agents that use tools

## MCP Server Setup

Once you have n8n running, connect it to Claude Code:

```json
"n8n-cloud": {
  "command": "~/.config/op/op-with-keychain.sh",
  "args": ["run", "--no-masking", "--", "npx", "-y", "n8n-mcp"],
  "env": {
    "N8N_API_URL": "https://your-n8n-instance.com/api/v1",
    "N8N_API_KEY": "op://Your-Vault/n8n-API-Key/credential"
  }
}
```

Now Claude can list, create, update, activate, and execute your n8n workflows directly from the terminal.

# Secrets Management -- 1Password CLI + macOS Keychain

## Why This Matters

API keys, tokens, and passwords should NEVER be:
- Hardcoded in your code
- Committed to GitHub (even private repos)
- Stored in plain text files

If you do any of these, you're one accident away from someone stealing your credentials. This guide sets up a secure system where your secrets are encrypted and only accessible when needed.

## The Stack

1. **1Password** -- Stores all your secrets (API keys, tokens, passwords)
2. **1Password CLI (`op`)** -- Lets your terminal access secrets programmatically
3. **Service Account Token** -- A special token that lets CLI tools access 1Password without biometric prompts
4. **macOS Keychain** -- Stores the service account token itself securely (encrypted at rest)
5. **Wrapper Script** -- Loads the token from Keychain before running `op` commands

This chain means: your secrets are in 1Password, accessed via CLI, authenticated by a token that's encrypted in your Mac's Keychain. Nothing is ever in plain text.

## Step 1: Get 1Password

1. Download 1Password from https://1password.com
2. Create an account (or get invited to a team vault)
3. Install the desktop app on your Mac

## Step 2: Install 1Password CLI

```bash
brew install --cask 1password-cli
```

Verify it works:
```bash
op --version
```

## Step 3: Create a Service Account

Service accounts let headless tools (like Claude Code) access 1Password without fingerprint/password prompts.

1. Go to your 1Password account settings in the browser
2. Navigate to Developer > Service Accounts
3. Create a new service account (e.g., "My-Agents")
4. Grant it access to the vault(s) it needs
5. Copy the service account token (starts with `ops_...`)

## Step 4: Store the Token in macOS Keychain

This is the secure way. The token is encrypted at rest by macOS.

```bash
security add-generic-password -s "OP_SERVICE_ACCOUNT_TOKEN" -a "$(whoami)" -w "YOUR_TOKEN_HERE" -A
```

Replace `YOUR_TOKEN_HERE` with your actual token. The `-A` flag allows any app to access it without prompting.

Verify it stored correctly:
```bash
security find-generic-password -s "OP_SERVICE_ACCOUNT_TOKEN" -a "$(whoami)" -w
```

## Step 5: Create the Wrapper Script

This script loads the token from Keychain before running any `op` command:

```bash
mkdir -p ~/.config/op
cat > ~/.config/op/op-with-keychain.sh << 'SCRIPT'
#!/bin/bash
export OP_SERVICE_ACCOUNT_TOKEN="$(security find-generic-password -s "OP_SERVICE_ACCOUNT_TOKEN" -a "$(whoami)" -w 2>/dev/null)"
exec /opt/homebrew/bin/op "$@"
SCRIPT
chmod +x ~/.config/op/op-with-keychain.sh
```

## Step 6: Store Your First Secret

```bash
# Store an API key in 1Password
op item create --category=login --title="My-API-Key" --vault="Your-Vault" credential="sk-abc123..."
```

## Step 7: Use op:// References in MCP Configs

Instead of putting API keys directly in your Claude Code settings, use `op://` references:

```json
"exa": {
  "command": "~/.config/op/op-with-keychain.sh",
  "args": ["run", "--no-masking", "--", "npx", "-y", "exa-mcp-server"],
  "env": {
    "EXA_API_KEY": "op://Your-Vault/EXA-API-Key/credential"
  }
}
```

When Claude Code starts this MCP server, the wrapper script loads your Keychain token, `op run` resolves the `op://` reference, and the API key is injected as an environment variable. It never touches disk in plain text.

## Environment Variables (.env files)

For project-specific secrets that don't need 1Password (like local dev passwords), use `.env` files:

```bash
# Create a .env file
echo "DATABASE_URL=postgres://localhost/mydb" > .env

# Make sure .gitignore includes it
echo ".env" >> .gitignore
```

The `.env` file stays local on your machine. The `.gitignore` ensures it never gets committed to GitHub.

## Quick Reference

| What | Where It Goes |
|------|--------------|
| API keys & tokens | 1Password vault, accessed via `op://` references |
| 1Password service account token | macOS Keychain (encrypted) |
| Local dev passwords | `.env` file (git-ignored) |
| MCP server configs | `~/.claude/settings.json` with `op://` references |
| Never ever | Hardcoded in code, committed to git, plain text files |

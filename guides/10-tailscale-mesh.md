# Tailscale -- Multi-Machine Mesh Network

## What Is Tailscale?

Tailscale creates a private VPN between your devices. Any machine on your Tailscale network can securely talk to any other machine, no matter where they are physically. It works through firewalls, NAT, and across different networks.

**Think of it like this:** Your Mac at home and your Mac Mini at the office become neighbors on the same private network, even though they're on different WiFi networks in different buildings.

## What Can You Do With It?

- **SSH from anywhere:** Access your home Mac from your office Mac (or phone)
- **File sharing:** Transfer files between machines securely
- **Remote development:** Run Claude Code on one machine, connect to it from another
- **Run services:** Host a database or n8n on one machine, access it from all others
- **Keep agents running:** Start a Claude Code session on your desktop, check in from your laptop

## Setup

### Install on Mac
```bash
# Install via Mac App Store or:
brew install --cask tailscale
```

Open the Tailscale app, sign in with your account, and your machine joins the network.

### Install on Linux (VPS)
```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```

### Key Concepts

**Tailnet:** Your private network. Only devices you've authorized can join.

**MagicDNS:** Each device gets a name (like `matts-macbook`) you can use instead of IP addresses.

**Tailscale SSH:** Built-in SSH that uses your Tailscale identity. No SSH keys to manage.

**Tags:** Labels for machines that control access. e.g., `tag:server` lets all users SSH to tagged machines.

## Tyler's Setup (for reference)

Tyler has 7 machines networked:
- MBP M4 Max (main laptop)
- Mac Studio (home desktop)
- Gigawatt M1 Max (autonomous agent machine)
- Archie Mac Mini
- Ghostie MBP M5 (Sara's machine)
- Hostinger VPS (Europe)
- UGREEN NAS

Any machine can SSH to any other machine. Agents on one machine can trigger actions on another.

## Common Patterns

### SSH Between Machines
```bash
# From your laptop to your Mac Mini
ssh your-mac-mini

# Run a command remotely
ssh your-mac-mini "ls ~/projects"
```

### Keep Claude Code Running Remotely
```bash
# On your Mac Mini at the office
tmux new-session -d -s work 'claude remote-control --name "Office Agent"'

# From your laptop at home
ssh your-mac-mini
tmux attach -t work
# Now you can see and interact with the Claude Code session
```

### Run n8n on One Machine, Access From All
```bash
# n8n running on your Mac Mini at http://localhost:5678
# With Tailscale, access it from any device at:
# http://your-mac-mini:5678
```

## When to Set This Up

Tailscale is most useful when you have 2+ machines. If you're working from a single laptop, you don't need it yet. But once you add a second machine (Mac Mini, VPS, NAS), Tailscale is the glue that ties them together.

## Important Lessons (from Tyler's experience)

- SSH rules: `dst: autogroup:self` only allows SSH to your OWN devices
- For cross-user SSH: Tag devices as `tag:server` in ACL rules
- Tagging a device changes its identity -- may need re-auth
- The Tailscale CLI on Mac is at `/Applications/Tailscale.app/Contents/MacOS/Tailscale` (not on PATH by default)
- Always set PATH explicitly when running remote commands via SSH

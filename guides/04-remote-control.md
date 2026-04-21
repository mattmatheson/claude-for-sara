# Remote Control -- Use Claude Code From Your Phone

## What Is Remote Control?

Remote Control lets you continue a Claude Code terminal session from your phone, tablet, or any browser. Claude still runs on your computer, but you interact with it remotely through the Claude app or claude.ai/code.

This means you can:
- Start a task on your laptop, then continue it from your iPhone while you're away
- Have Claude working on your machine while you monitor from bed
- Run long tasks and check in from anywhere

## Requirements

- Claude Pro or Max plan
- Authenticated via claude.ai (not API key)
- Your computer must be on and connected to the internet

## Setup

### Option 1: Start a New Remote Session
```bash
claude remote-control --name "My Project"
```

### Option 2: Enable Remote Control in an Existing Session
Type inside Claude Code:
```
/remote-control
```
or the shorthand:
```
/rc
```

Both options will display:
- A URL you can open in any browser
- A QR code you can scan with the Claude mobile app

## Connecting From Your Phone

1. Open the Claude app on your iPhone/iPad
2. Go to the "Code" section
3. Either scan the QR code or find your session by name
4. You're now connected. Type prompts, see results, approve actions.

## Keeping Sessions Alive

If you close your terminal, the remote session dies. Use `tmux` to keep it running in the background:

```bash
# Start a persistent remote session
tmux new-session -d -s remote 'claude remote-control --name "Always On"'
```

Now you can close your terminal, log out, or even SSH in from another machine, and the session stays alive.

To reconnect to see it locally:
```bash
tmux attach -t remote
```

## How It Works

- Your computer runs Claude Code locally (with full access to your files, git, tools)
- A secure tunnel connects your terminal to claude.ai
- The Claude app/website acts as a remote display and input
- All execution happens on YOUR machine, not in the cloud
- Auto-reconnects after laptop sleep or network drops
- Works behind NAT, firewalls, and home routers (no port forwarding needed)

## Teleport (Bonus)

`/teleport` (or `/tp`) is similar but pushes your entire session to claude.ai/code as a web session. The key difference: Remote Control keeps running on your machine. Teleport moves execution to the cloud.

## Tips

- Remote Control has about 10 minutes of sleep tolerance. If your laptop sleeps longer, the session may disconnect.
- For always-on access, keep your computer plugged in with sleep disabled (or use a desktop Mac / Mac Mini).
- You can name sessions to keep them organized: `claude remote-control --name "Website Redesign"`

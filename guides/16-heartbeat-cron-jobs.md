# Heartbeat & Cron Jobs -- Making Claude Code Run Autonomously

## What This Is

Right now, Claude Code only works when you're sitting at the terminal talking to it. But what if it could wake up on its own, check for new messages, review your task list, and take action -- all while you're on a job site, at a shoot, or asleep?

That's what a **heartbeat system** does. It's a scheduled script that runs every few minutes, checks for signals (new Slack messages, iMessages, tasks, etc.), and decides whether to wake up Claude Code to handle them.

**Think of it like a security guard doing rounds.** Every 5 minutes, they walk the building, check the doors, and only call for backup if something needs attention.

## The Two Pieces

### 1. Cron Jobs / launchd (The Scheduler)

macOS has a built-in scheduling system called **launchd**. You give it a config file (called a "plist") that says "run this script every X minutes" and macOS handles the rest -- even after reboots.

**Linux/VPS equivalent:** cron jobs (`crontab -e`)

### 2. Heartbeat Script (The Decision Maker)

The script that launchd runs. It collects signals, decides if anything needs attention, and if so, spawns Claude Code (or another AI agent) to handle it.

## Setting Up a Basic Heartbeat

### Step 1: Create Your Check Script

Create `~/heartbeat/check.sh`:

```bash
#!/bin/bash
# Simple heartbeat -- checks for signals and wakes Claude if needed

LOG_DIR="$HOME/heartbeat/logs"
mkdir -p "$LOG_DIR"
LOG="$LOG_DIR/heartbeat-$(date +%Y-%m-%d).log"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Heartbeat: Starting check" >> "$LOG"

# ============================================
# SIGNAL SOURCES -- Add your own checks here
# ============================================

SIGNALS=0
CONTEXT=""

# Check 1: Are there trigger files? (manual requests you drop in a folder)
TRIGGER_DIR="$HOME/heartbeat/triggers"
mkdir -p "$TRIGGER_DIR"
if ls "$TRIGGER_DIR"/*.trigger 1>/dev/null 2>&1; then
    SIGNALS=$((SIGNALS + 1))
    TRIGGER_CONTENT=$(cat "$TRIGGER_DIR"/*.trigger)
    CONTEXT="$CONTEXT\nTRIGGER: $TRIGGER_CONTENT"
    echo "  Signal: trigger file found" >> "$LOG"
fi

# Check 2: Unread messages? (placeholder -- customize for your setup)
# You could check iMessage, Slack, email, etc.

# Check 3: Git changes? (are there uncommitted files in your project?)
PROJECT_DIR="$HOME/your-project"
if [ -d "$PROJECT_DIR/.git" ]; then
    UNCOMMITTED=$(cd "$PROJECT_DIR" && git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
    if [ "$UNCOMMITTED" -gt 5 ]; then
        SIGNALS=$((SIGNALS + 1))
        CONTEXT="$CONTEXT\nGIT: $UNCOMMITTED uncommitted files in project"
        echo "  Signal: $UNCOMMITTED uncommitted files" >> "$LOG"
    fi
fi

# ============================================
# DECISION: Wake or sleep?
# ============================================

if [ "$SIGNALS" -eq 0 ]; then
    echo "[$(date '+%H:%M:%S')] No signals. Sleeping." >> "$LOG"
    exit 0
fi

echo "[$(date '+%H:%M:%S')] $SIGNALS signal(s) detected. Waking Claude..." >> "$LOG"

# ============================================
# WAKE: Spawn Claude Code with context
# ============================================

PROMPT="You woke up via heartbeat. Here's what needs attention:
$(echo -e "$CONTEXT")

Check each signal, take appropriate action, and post a summary when done."

# Run Claude in the background with a timeout
timeout 1800 claude -p "$PROMPT" --model sonnet --dangerously-skip-permissions \
    >> "$LOG_DIR/wake-$(date +%Y-%m-%d_%H%M%S).log" 2>&1

# Clean up processed triggers
rm -f "$TRIGGER_DIR"/*.trigger

echo "[$(date '+%H:%M:%S')] Wake complete." >> "$LOG"
```

Make it executable:
```bash
chmod +x ~/heartbeat/check.sh
```

### Step 2: Create the launchd Plist

Create `~/Library/LaunchAgents/com.yourdomain.heartbeat.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.yourdomain.heartbeat</string>

    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>/Users/YOURUSERNAME/heartbeat/check.sh</string>
    </array>

    <!-- Run every 5 minutes (300 seconds) -->
    <key>StartInterval</key>
    <integer>300</integer>

    <!-- Log output -->
    <key>StandardOutPath</key>
    <string>/Users/YOURUSERNAME/heartbeat/logs/launchd-stdout.log</string>
    <key>StandardErrorPath</key>
    <string>/Users/YOURUSERNAME/heartbeat/logs/launchd-stderr.log</string>

    <!-- Keep alive (restart if it crashes) -->
    <key>KeepAlive</key>
    <false/>

    <!-- Environment variables your script needs -->
    <key>EnvironmentVariables</key>
    <dict>
        <key>PATH</key>
        <string>/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin</string>
        <key>HOME</key>
        <string>/Users/YOURUSERNAME</string>
    </dict>
</dict>
</plist>
```

**Replace `YOURUSERNAME`** with your actual macOS username.

### Step 3: Load It

```bash
# Load the plist (starts the schedule)
launchctl load ~/Library/LaunchAgents/com.yourdomain.heartbeat.plist

# Verify it's running
launchctl list | grep heartbeat

# To stop it
launchctl unload ~/Library/LaunchAgents/com.yourdomain.heartbeat.plist
```

### Step 4: Test It

```bash
# Drop a trigger file to test
echo "Please check my email and summarize anything urgent" > ~/heartbeat/triggers/test.trigger

# Wait up to 5 minutes, or run manually
~/heartbeat/check.sh

# Check the logs
tail -20 ~/heartbeat/logs/heartbeat-$(date +%Y-%m-%d).log
```

## How Tyler's Production System Works

Tyler's heartbeat is a 1,000+ line script that runs every 5 minutes on a dedicated Mac. Here's the architecture:

### Signal Sources (checked in priority order)
1. **Trigger files** -- Explicit requests dropped by other systems
2. **Grand Central tasks** -- Fetches pending tasks from a Kanban API
3. **Slack messages** -- Monitors team channels for new messages
4. **iMessages** -- Checks for messages from whitelisted contacts
5. **Git status** -- Flags if too many uncommitted files

### Model Tiering (saves money)
Before waking an expensive AI model, a tiny local model (Ollama, free) triages the signals:
- **SLEEP** -- Nothing important, go back to sleep
- **WAKE HAIKU** -- Simple task, use the cheapest model (~$0.25/M tokens)
- **WAKE SONNET** -- Real work needed (~$3/M tokens)
- **WAKE OPUS** -- Complex multi-file task (~$15/M tokens)

### Budget Controls
- Daily spending cap ($25/day)
- Per-wake limits (Haiku $0.50, Sonnet $2.00, Opus $5.00)
- Tracked in a daily spending file

### Companion Services
| Service | Schedule | What It Does |
|---------|----------|-------------|
| Slack Responder | Every 60 seconds | Fast-polls Slack, drops triggers for urgent messages |
| Morning Brief | 6:00 AM daily | Generates a daily briefing |
| YouTube Pipeline | 4:00 AM daily | Downloads and transcribes new videos |
| Fleet Health | Every 15 minutes | Monitors all machines in the network |

## Building Up To This

You don't need to build a 1,000-line heartbeat on day one. Start simple:

**Week 1:** Basic heartbeat that checks for trigger files. Drop a `.trigger` file when you want Claude to do something overnight.

**Week 2:** Add Slack or iMessage monitoring. Now Claude wakes up when you message it.

**Week 3:** Add model tiering with Ollama. Now it picks the right-sized model for each task.

**Week 4:** Add budget controls and logging. Now it runs 24/7 without racking up costs.

**For Jaden (Mac Mini at office):** This is perfect for your always-on setup. The Mac Mini runs the heartbeat 24/7, monitors your 5 businesses, and you check in from your phone.

**For Matt (MacBook Pro):** Start with a simpler version that only runs when your laptop is open. Add the always-on version later if you get a dedicated machine.

## Key launchd Commands

```bash
# Load a plist (start the schedule)
launchctl load ~/Library/LaunchAgents/com.yourdomain.service.plist

# Unload (stop)
launchctl unload ~/Library/LaunchAgents/com.yourdomain.service.plist

# List all your services
launchctl list | grep yourdomain

# Run once immediately (for testing)
launchctl start com.yourdomain.heartbeat

# Check if it ran recently
launchctl list com.yourdomain.heartbeat
# Exit code 0 = success, non-zero = error
```

## Common Gotchas

1. **PATH issues** -- launchd doesn't load your shell profile. Always set PATH explicitly in the plist.
2. **Home directory** -- Set HOME in the plist environment variables.
3. **Permissions** -- The script runs as your user but without a terminal. Make sure it doesn't need interactive input.
4. **Sleep/Wake** -- launchd jobs don't run while your Mac is asleep. If you need always-on, disable sleep or use a Mac Mini/desktop.
5. **Logs** -- Always log to a file. You can't see launchd output in a terminal.

# iMessage Integration -- Let Claude Code Read & Send Texts

## What This Is

Claude Code can read your iMessage history and send iMessages on your behalf, all from the terminal. This means your AI agent can:

- Read incoming messages and respond
- Send status updates to clients or team members
- Monitor specific conversations for keywords
- Auto-respond when you're busy on a job site or at a shoot

**Important:** On a single-Mac setup, Claude Code sends messages **as you** (from your phone number/Apple ID). Recipients won't know it's AI unless you tell them. That's why agent identification is critical.

## The Two Approaches

### Approach 1: Single Mac (Claude Code sends as you)

This is what you'll start with. Claude Code runs on your Mac and sends iMessages through your Messages app. The messages come from YOUR phone number.

**Pros:** Simple setup, no extra hardware
**Cons:** People think it's you talking

**Solution:** Always have Claude sign its messages so people know it's the agent, not you.

### Approach 2: Dedicated Agent Mac (sends as a separate account)

Tyler's setup: A separate Mac (the M1 Max "Gigawatt") has its own Apple ID and iMessage account. Claude Code on that machine sends as "Gigawatt" -- a clearly separate identity.

**Pros:** Clean separation, recipients see a different sender
**Cons:** Requires a second Mac and Apple ID

**You can start with Approach 1 and upgrade to Approach 2 later.**

## Setting Up iMessage Access

### Step 1: Grant Full Disk Access

Claude Code needs Full Disk Access (FDA) to read your message database.

1. Open **System Settings** > **Privacy & Security** > **Full Disk Access**
2. Click the **+** button
3. Add your terminal app (Terminal, iTerm, Ghostty, etc.)
4. **Restart your terminal app** after granting access

Without FDA, you can still SEND messages but cannot READ history.

### Step 2: Install Message Tools

```bash
# For reading/exporting message history
brew install imessage-exporter

# For a nicer CLI interface (optional but recommended)
brew install steipete/tap/imsg
```

**If you install imsg**, also grant FDA to the imsg binary:
1. System Settings > Privacy & Security > Full Disk Access
2. Add: `/opt/homebrew/Cellar/imsg/VERSION/libexec/imsg`
   (Replace VERSION with whatever version installed)

### Step 3: Export Your Message History (Optional)

This creates searchable text files of all your conversations:

```bash
# Export all messages as plain text
imessage-exporter -f txt -o ~/imessage-export/ -c basic

# Check what was exported
ls ~/imessage-export/ | head -20
du -sh ~/imessage-export/
```

Now Claude Code can search and read your entire message history:
```
Search my iMessage export at ~/imessage-export/ for any messages
from clients about the Johnson project
```

## Sending Messages

### Send to an Individual

```bash
osascript -e '
tell application "Messages"
    set targetService to 1st service whose service type = iMessage
    set targetBuddy to buddy "+15551234567" of targetService
    send "Hey, just finished reviewing the project files. Everything looks good.

—Claude Code 🤖" to targetBuddy
end tell
'
```

**Replace `+15551234567`** with the actual phone number.

### Send to a Group Chat

First, find your group chat names:
```bash
osascript -e 'tell application "Messages" to get the name of every chat'
```

Then send:
```bash
osascript -e '
tell application "Messages"
    set targetChat to chat "Your Group Chat Name"
    send "Status update: All deliverables uploaded to the shared drive.

—Claude Code 🤖" to targetChat
end tell
'
```

### Reading Recent Messages

With imsg CLI:
```bash
# List recent chats
imsg chats --limit 10 --json

# Read message history from a specific chat
imsg history --chat-id CHAT_ID --limit 20 --json
```

With SQLite (works without imsg):
```bash
sqlite3 ~/Library/Messages/chat.db "
SELECT datetime(m.date/1000000000 + 978307200, 'unixepoch', 'localtime') as time,
       CASE WHEN m.is_from_me = 1 THEN 'Me' ELSE h.id END as sender,
       m.text
FROM message m
LEFT JOIN handle h ON m.handle_id = h.ROWID
JOIN chat_message_join cmj ON m.ROWID = cmj.message_id
JOIN chat c ON cmj.chat_id = c.ROWID
WHERE c.chat_identifier = '+15551234567'
ORDER BY m.date DESC LIMIT 10;
"
```

## Agent Identification (CRITICAL)

**Every message Claude Code sends MUST clearly identify itself as AI.** This is non-negotiable.

### Why This Matters

If Claude sends a message from your phone number and the recipient thinks it's you, that's deceptive. Even if the content is accurate, the trust violation when they find out is worse than any convenience gained.

### Choose Your Signature

Pick a signature style and stick with it:

```
—Claude Code 🤖
```
```
—[Your Agent Name] (AI Assistant)
```
```
—Matt's AI Agent
```
```
—Jaden's Assistant (automated)
```

### Set It Up in Your CLAUDE.md

Add this to your project's `CLAUDE.md`:

```markdown
## iMessage Rules

- Every outgoing iMessage MUST end with the signature: —Claude Code 🤖
- NEVER send a message without the signature
- NEVER send messages to contacts not in the approved list below
- Always ask before sending to a new contact for the first time

## Approved Contacts
| Name | Phone | Notes |
|------|-------|-------|
| [Your Name] | +1XXXXXXXXXX | Me (for testing) |
```

Start with just yourself as the approved contact. Add more as you get comfortable.

## Safety Controls

### Whitelist Contacts

Don't let Claude message anyone it wants. Create an explicit whitelist in your CLAUDE.md:

```markdown
## Approved iMessage Contacts
- Me: +1XXXXXXXXXX (testing only)
- [Business Partner]: +1XXXXXXXXXX
- [Client Name]: +1XXXXXXXXXX

## NEVER Message
- Do not message any contact not on the approved list
- Do not message clients about pricing without my approval
- Do not send more than 3 messages per hour to any single contact
```

### Start in Read-Only Mode

Before letting Claude send messages, start by only letting it READ:

```
Read my recent iMessages from +15551234567 and summarize
what they're asking about
```

Once you're comfortable with how it interprets messages, then enable sending.

### Test With Yourself First

Send a test message to your own phone number:

```
Send an iMessage to +1XXXXXXXXXX saying "Test message from Claude Code"
with the agent signature
```

Check your phone. If it arrives and looks right, you're good.

## Use Cases

### For Matt (Filmmaker)
- **Client updates:** "Your edit is 80% done. Final cut tomorrow by 3pm."
- **Scheduling:** Read incoming texts about shoot dates, add to calendar, confirm
- **Delivery notifications:** "Your photos are uploaded to the shared link: [URL]"
- **Auto-reply on set:** "Matt is on set right now. He'll get back to you after wrap."

### For Jaden (Construction)
- **Project updates to clients:** "Framing is complete on the Johnson residence. Drywall starts Monday."
- **Subcontractor coordination:** Read sub texts, relay schedule changes
- **Estimate follow-ups:** "Following up on the estimate we sent last week for the Smith project."
- **Emergency monitoring:** Watch for urgent messages while you're on another job site

## Connecting to the Heartbeat

Once you have the heartbeat system (Guide 16) running, you can add iMessage as a signal source:

```bash
# In your heartbeat script, add this check:
IMSG_COUNT=$(sqlite3 ~/Library/Messages/chat.db "
SELECT COUNT(*) FROM message
WHERE date > (strftime('%s','now','-5 minutes') - 978307200) * 1000000000
AND is_from_me = 0;" 2>/dev/null)

if [ "$IMSG_COUNT" -gt 0 ]; then
    SIGNALS=$((SIGNALS + 1))
    CONTEXT="$CONTEXT\nIMESSAGE: $IMSG_COUNT new messages in last 5 minutes"
fi
```

Now your heartbeat wakes Claude when you get a text. Claude reads it, decides if action is needed, and either responds or files it for later.

## Common Issues

### "Can't get buddy" error
You haven't messaged this contact via iMessage before. Send them a manual message first to establish the conversation.

### "Operation not permitted" when reading
Your terminal doesn't have Full Disk Access. Go back to Step 1.

### Messages not arriving
1. Check Messages app is signed in to iMessage
2. Check internet connection
3. Try sending manually from Messages app first
4. Restart Messages: `killall Messages && open -a Messages`

### Escaping special characters
If your message has single quotes, escape them:
```bash
osascript -e 'tell application "Messages" to send "Don'\''t forget the meeting" to buddy "+15551234567"'
```

## Security Notes

- **Your chat.db contains ALL your messages.** Protect Full Disk Access carefully.
- **Never commit message exports to git.** Add `imessage-export/` to `.gitignore`.
- **Exported messages are plain text.** Anyone with file access can read them.
- **Consider encrypting your export directory** if you keep it around.
- **The SQLite database is locked while Messages is running.** Some tools copy it first to avoid conflicts.

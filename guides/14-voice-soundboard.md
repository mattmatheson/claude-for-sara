# Voice & Soundboard -- Making Claude Talk

## What This Is

You can make Claude Code speak out loud when it finishes a task. It uses ElevenLabs for natural text-to-speech and plays celebrity soundboard clips (Arnold, Pacino, Samuel L. Jackson, etc.) as reactions. Think of it like giving your AI agent a personality with a voice.

**Cost:** About $0.75/month at 50 messages per day. Pennies.

## How It Works

1. Claude Code finishes a task (a "Stop" hook fires)
2. A Python script reads Claude's response
3. Claude Haiku rewrites it as a casual spoken script with soundboard cues
4. ElevenLabs generates the speech audio
5. macOS `afplay` plays the TTS + soundboard clips sequentially

If ElevenLabs is unavailable, it falls back to macOS `say` command (Samantha voice).

## What You Need

### Prerequisites
- macOS (uses `afplay` for audio playback)
- Python 3.10+
- An Anthropic API key (for Claude Haiku rewriting)
- An ElevenLabs API key (for natural TTS)

### Install Dependencies

```bash
pip3 install --user anthropic elevenlabs requests
```

### Get API Keys

1. **Anthropic:** https://console.anthropic.com/settings/keys
2. **ElevenLabs:** https://elevenlabs.io -- sign up (free tier gives you characters/month), then go to Settings > API Keys

### Set Environment Variables

Add to your `~/.zshrc`:
```bash
export ANTHROPIC_API_KEY="sk-ant-your-key-here"
export ELEVENLABS_API_KEY="sk_your-key-here"
```

Then `source ~/.zshrc`.

**Better approach (once you set up 1Password CLI in Guide 03):**
Store these keys in 1Password and pull them at runtime instead of putting them in plaintext in your shell config.

## The Soundboard Clips

190 audio clips across 10 celebrities, organized by mood:

| Celebrity | Clips | Example Moods |
|-----------|-------|---------------|
| Arnold Schwarzenegger | 20 | success, starting, trust, funny |
| Christian Bale | 16 | success, error, funny |
| Robert De Niro | 17 | greeting, farewell, agreement |
| Chris Farley | 18 | funny, error |
| R. Lee Ermey (Hartman) | 11 | error |
| Jack Nicholson | 26 | greeting, emphasis, farewell |
| Mr. T | 24 | success, funny, emphasis |
| Al Pacino | 18 | greeting, success, farewell |
| Joe Pesci | 20 | greeting, funny, agreement |
| Samuel L. Jackson | 20 | success, funny, emphasis |

### Where to Get Soundboard Clips

Search for free celebrity soundboard apps and websites. Good sources:
- **Soundboard.com** -- large collection of movie quote clips
- **101soundboards.com** -- categorized by celebrity
- **MyInstants.com** -- short sound effect clips
- **Realm of Darkness Soundboards** -- classic movie quotes

Download MP3 clips and organize them into folders:
```
~/sounds/
  ├── arnold/
  │   ├── terrific.mp3
  │   ├── good.mp3
  │   └── illbeback.mp3
  ├── pacino/
  │   ├── hooah.mp3
  │   └── sayhello.mp3
  └── samuel/
      ├── yep.mp3
      └── english.mp3
```

Name files descriptively so you know what each one says.

## Setting Up the Hook

### Step 1: Create the Hook Script

Create a file at `~/.claude/hooks/voice_feedback/voice_hook.py`:

```python
#!/usr/bin/env python3
"""Simple voice hook for Claude Code -- reads response, speaks it."""
import sys
import os
import json
import random
import subprocess
import tempfile
from pathlib import Path

# Config
SOUNDS_DIR = Path.home() / "sounds"  # Your soundboard clips folder
MIN_RESPONSE_LENGTH = 50  # Don't speak very short responses

def get_soundboard_clip(mood="success"):
    """Pick a random clip from the given mood category."""
    clips = []
    if SOUNDS_DIR.exists():
        for celeb_dir in SOUNDS_DIR.iterdir():
            if celeb_dir.is_dir():
                for clip in celeb_dir.glob("*.mp3"):
                    clips.append(clip)
    if clips:
        return random.choice(clips)
    return None

def speak_with_say(text):
    """Fallback: use macOS say command."""
    subprocess.run(["say", "-v", "Samantha", text], timeout=30)

def speak_with_elevenlabs(text):
    """Use ElevenLabs for natural TTS."""
    try:
        from elevenlabs.client import ElevenLabs
        from elevenlabs import VoiceSettings

        client = ElevenLabs(api_key=os.environ.get("ELEVENLABS_API_KEY"))
        audio = client.text_to_speech.convert(
            text=text[:500],  # Keep it short
            voice_id="21m00Tcm4TlvDq8ikWAM",  # Rachel voice
            model_id="eleven_flash_v2_5",
            voice_settings=VoiceSettings(
                stability=0.5,
                similarity_boost=0.75,
                style=0.0,
                use_speaker_boost=True
            )
        )

        with tempfile.NamedTemporaryFile(suffix=".mp3", delete=False) as f:
            for chunk in audio:
                f.write(chunk)
            f.flush()
            subprocess.run(["afplay", f.name], timeout=30)
            os.unlink(f.name)
    except Exception:
        speak_with_say(text)

def main():
    # Read Claude's response from stdin
    response = sys.stdin.read()
    if len(response) < MIN_RESPONSE_LENGTH:
        return

    # Play a soundboard clip first
    clip = get_soundboard_clip("success")
    if clip:
        subprocess.run(["afplay", "--volume", "0.7", str(clip)], timeout=10)

    # Speak a summary
    # Trim to first meaningful sentence
    summary = response.strip().split('\n')[0][:200]
    if os.environ.get("ELEVENLABS_API_KEY"):
        speak_with_elevenlabs(summary)
    else:
        speak_with_say(summary)

if __name__ == "__main__":
    main()
```

### Step 2: Make It Executable

```bash
chmod +x ~/.claude/hooks/voice_feedback/voice_hook.py
```

### Step 3: Configure the Hook

Add to your `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "python3 ~/.claude/hooks/voice_feedback/voice_hook.py"
          }
        ]
      }
    ]
  }
}
```

### Step 4: Test It

```bash
echo "Task completed successfully! The file has been updated." | python3 ~/.claude/hooks/voice_feedback/voice_hook.py
```

You should hear a soundboard clip followed by spoken text.

## Customization

### Change the Voice
ElevenLabs has many voices. Browse them at https://elevenlabs.io/voice-library. Replace the `voice_id` in the script.

Common voices:
- Rachel: `21m00Tcm4TlvDq8ikWAM` (warm female -- default)
- Josh: `TxGEqnHWrfWFTfGW9XjX` (deep male)
- Adam: `pNInz6obpgDQGcFmaJgB` (mature male)

### Add Your Own Soundboard Clips
Drop any MP3 file into a subfolder of your `~/sounds/` directory. The script picks randomly from whatever's there.

### Disable Temporarily
Comment out the Stop hook in your `settings.json` or rename the script.

## Pro Mode: Conversational Voice

Tyler's full setup uses Claude Haiku to rewrite Claude's response as a casual spoken script with specific soundboard interjections placed at natural breakpoints. The Haiku call adds ~$0.0004 per message. Ask Tyler for the full `conversational_voice.py` if you want the advanced version.

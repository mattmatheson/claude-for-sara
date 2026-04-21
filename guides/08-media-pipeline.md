# Media Pipeline -- MacWhisper + Downie 4 + Transloader

## Overview

This pipeline lets you capture, transcribe, and process audio/video content efficiently. It's the toolchain Tyler uses for processing YouTube videos, meeting recordings, voice memos, and more.

## MacWhisper

**What it is:** A macOS app that runs OpenAI's Whisper speech-to-text model locally on your Mac. No internet required, no API costs, unlimited usage.

**What it does:**
- Transcribe audio/video files to text
- Real-time dictation (hold a hotkey, speak, release to inject text)
- Multiple language support
- Export transcripts in various formats

**Free vs Pro:**
- Free: Whisper Kit models (Large V2, V3) -- good quality, solid speed
- Pro: Parakeet model -- better accuracy, faster processing, more features

**Setup for dictation:**
1. Open MacWhisper > Settings
2. Set a hotkey (Tyler uses Right Option key)
3. Hold the key, speak, release -- text appears wherever your cursor is
4. Enable "Recording History" to keep a log of everything you dictate

**Pro tip:** Use dictation to talk to Claude Code instead of typing. Hold your MacWhisper hotkey, speak your prompt, release, and it injects the text into the terminal. Way faster than typing.

## Downie 4

**What it is:** A macOS app that downloads videos from YouTube and 1,000+ other sites.

**What it does:**
- Download any YouTube video in any quality
- Extract audio only (for transcription)
- Batch download playlists or channels
- Save to organized folders

**Why it's useful:**
- Download videos for offline processing
- Feed video audio into MacWhisper for transcription
- Build a local library of reference content

**Get it:** Available on the Mac App Store or https://software.charliemonroe.net/downie/

## Transloader

**What it is:** A macOS app that lets you send URLs between your devices. Open a link on your iPhone and have it open on your Mac, or vice versa.

**Why it's useful in this pipeline:**
- Find a video on your phone, send it to your Mac for Downie to download
- Share links between machines without copy-pasting

## The Full Pipeline

1. **Find content** (YouTube video, podcast, meeting recording)
2. **Download** with Downie 4 (or record with Granola for meetings)
3. **Transcribe** with MacWhisper (Whisper or Parakeet model)
4. **Process** with Claude Code (summarize, extract insights, create action items)
5. **Store** results in your repos or knowledge base

## Voice-First Workflow

One of the most powerful setups is going voice-first:

1. **MacWhisper dictation** to talk to Claude Code (no typing)
2. **Granola** to auto-record and transcribe all your meetings
3. **Claude Code** to analyze transcripts and extract insights
4. **Remote Control** to continue from your phone when away from desk

This means you barely type anything. You speak, Claude listens, processes, and acts.

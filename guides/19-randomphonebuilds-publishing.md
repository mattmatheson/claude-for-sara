# Guide 19 -- RandomPhoneBuilds Publishing Pattern

## What it is

Matt's got a GitHub Pages site called RandomPhoneBuilds at **https://mattmatheson.github.io/RandomPhoneBuilds/**. It's where he dumps research docs, guides, and articles he wants to be able to pull up on his phone or share with someone.

The magic: a single sentence to Claude ("push this to RPB as a guide called X") produces a styled HTML page live on the internet in about a minute.

The article you read before starting this repo? That's an RPB page.

## Why this matters for you

You don't need your own RPB site. But the pattern is worth copying:

- A GitHub repo with a simple homepage that auto-lists its subfolders
- GitHub Pages hosting (free)
- A CLAUDE.md in the repo that teaches Claude exactly how to add a new entry
- A GitHub Action that auto-merges Claude's pushes to `main`

It's the cheapest way to have a personal publishing pipeline that Claude can drive for you.

## Anatomy of RPB

```
RandomPhoneBuilds/
├── index.html              Dynamic homepage (reads GitHub API for folders)
├── favicon.ico
├── CLAUDE.md               The instructions Claude follows when you say "add to RPB"
├── .github/workflows/      Auto-merge action for claude/* branches
├── crt-comparison-guide/
│   └── index.html          A standalone article
├── coffee-brewing-guide/
│   └── index.html
├── claude-for-sara-getting-started/
│   └── index.html          The one Matt made for Sara
└── [many more folders, each an article]
```

The root `index.html` uses the GitHub API at page-load to list all subfolders, pulls each one's `<title>` tag for the card, and sorts by a `<meta name="published">` date in each article's head.

## The CLAUDE.md rules (the important bit)

The RPB CLAUDE.md tells Claude:

1. When Matt says "put this on RPB," pick a kebab-case folder name.
2. Build the HTML with a specific style (Inter font, #C42020 red accent, Apple-ish clean layout, responsive).
3. Include a `<meta name="published" content="YYYY-MM-DD">` tag (the homepage sorts by this).
4. Include a **Listen button** (Web Speech API) with a whitelisted voice picker and speed control -- full spec in the file.
5. Commit with a message like "Add FOLDER: description" and push to main.
6. If push-to-main fails with a 403, push to a `claude/*` branch -- an action auto-merges within 30 seconds.

That CLAUDE.md file is essentially the whole publishing pipeline codified. You write the rules once, and Claude follows them forever.

## Making your own version

If you want this pattern on your account, here's the blueprint:

### 1. Fork or copy the structure
```bash
gh repo clone mattmatheson/RandomPhoneBuilds ~/my-articles
cd ~/my-articles
```

Or start fresh with the bare minimum:
- An `index.html` that uses the GitHub API to list subfolders
- A `CLAUDE.md` with your publishing rules
- GitHub Pages enabled in repo settings -> Pages -> Deploy from main branch

### 2. Point it at your account
```bash
gh repo create my-articles --public --source=. --push
```
In repo Settings -> Pages, set Source to `main` branch, `/ (root)` folder.

### 3. Auto-merge Action (optional but recommended)
`.github/workflows/auto-merge-claude.yml`:
```yaml
name: Auto-merge claude/* branches to main
on:
  push:
    branches:
      - 'claude/**'
jobs:
  merge:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - run: |
          git config user.name "github-actions[bot]"
          git config user.email "github-actions[bot]@users.noreply.github.com"
          git checkout main
          git merge --ff-only ${{ github.ref_name }} || git merge ${{ github.ref_name }} -m "Auto-merge from ${{ github.ref_name }}"
          git push origin main
          git push origin --delete ${{ github.ref_name }}
```

This gives Claude a push-safe outlet even if it hits a main branch protection rule.

## Workflow from Claude's side

Now when you say: *"Push a page to my articles site about Cookeville barbecue"*

Claude:
1. Creates folder `cookeville-bbq`
2. Writes `cookeville-bbq/index.html` following the rules in `CLAUDE.md`
3. Commits with a descriptive message
4. Pushes to `main` (or falls back to `claude/cookeville-bbq` if protected)
5. Gives you the URL

Live in about 60 seconds. You never touched the HTML.

## Why this is the sneakiest-useful pattern in Matt's stack

Because it makes publishing content friction-free, Matt actually does it. Research he'd normally keep as a scratch Markdown file on his desktop becomes a shareable link. Conversations with Claude that would evaporate become a permanent page.

It's not the flashiest part of his setup. But it's one of the most-used.

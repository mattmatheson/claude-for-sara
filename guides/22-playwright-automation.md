# Guide 22 -- Playwright Browser Automation

## What it is
Playwright MCP gives Claude full control of a real Chromium browser. Not "read this page" -- actually *drive* a browser. Navigate, click buttons, fill forms, upload files, download files, take screenshots, run arbitrary JavaScript on the page, watch network requests.

This is the single most-useful MCP server for anything involving a website that doesn't have a clean API.

## Install

```bash
npm install -g playwright-mcp
npx playwright install chromium
```

Add to `~/.claude/settings.json` under `mcpServers`:
```json
"playwright": {
  "command": "playwright-mcp",
  "args": []
}
```
(It's already in `configs/starter-settings.json` in this repo.)

Restart Claude Code. Confirm it loaded with `/mcp`.

## What Claude can do with it

| Capability | Example command to Claude |
|---|---|
| Navigate | "Open github.com/anthropics/claude-code" |
| Read the page | "What's on this page?" -- Claude gets an accessibility snapshot |
| Click | "Click the README link" |
| Fill forms | "Fill the search box with 'MCP' and hit enter" |
| Type | "Type my email into the login field" |
| Take a screenshot | "Screenshot the whole page" |
| Run JavaScript | "Run `document.querySelectorAll('a').length` on the page" |
| Network inspection | "List all network requests" |
| Download files | "Click the download link and save it to ~/Downloads" |
| Multi-tab | "Open this in a new tab and compare to the first one" |
| Handle dialogs | "Accept any confirm dialog that pops up" |
| File upload | "Upload this image to the form" |

## Playwright vs chrome-devtools MCP

You have both in the starter config. They overlap a lot. Pick based on task:

- **Playwright** -- better for flows (login, multi-step forms, scraping sequences). Headless by default. Isolated context per run.
- **chrome-devtools** -- better for inspecting a page you're already looking at in your own Chrome. Network tab, Lighthouse audits, running JS in a real session.

Matt uses Playwright for almost everything scraping/automation and reserves chrome-devtools for debugging a live page he's already testing in the browser.

## Recipe 1 -- scrape a page into a markdown file

Say this to Claude:
> "Use Playwright to open https://anthropic.com/news, grab the headlines and dates of the latest 10 posts, and save them to news.md as a bulleted list."

What Claude does:
1. `browser_navigate` to the URL
2. `browser_snapshot` to see the page structure
3. `browser_evaluate` with a querySelector to pull the headlines
4. Writes the result to `news.md`

## Recipe 2 -- automate a login and download something

Matt's actual use case: downloading statements from a vendor portal.

> "Log in to vendor.com with email X and password from 1Password (`op read op://Private/Vendor/password`), navigate to Statements, download the latest PDF to ~/Downloads/vendor-statement.pdf."

Claude will:
1. Pull the password from 1Password (guide 03)
2. `browser_navigate` to the login page
3. `browser_fill_form` with email + password
4. `browser_click` Log In
5. `browser_wait_for` the Statements link to appear
6. `browser_click` Statements
7. Click the latest PDF, handle the download dialog, save to the target path

Write this once as a skill (guide 04) and you've got a one-word monthly statement grabber.

## Recipe 3 -- take a full-page screenshot for an article

> "Open https://mysite.com/blog/post-X and take a full-page screenshot. Save it to ~/Desktop/post-X.png."

One command. Useful for archiving, sharing, or feeding a screenshot into an image-gen workflow.

## Recipe 4 -- test a UI you just built

You built a web app. You want to make sure the signup flow works end-to-end without clicking through yourself.

> "Open localhost:3000, click Sign Up, fill in test@example.com and a random password, submit, and tell me if the welcome page loads correctly."

This is Playwright being a little QA agent.

## Recipe 5 -- book downloads (Matt's pattern)

Matt has a feedback memory: *"Get me a book = Anna's Archive + Playwright + curl to ~/ebooks/, one at a time."*

When he says "get me a book called X":
1. Claude opens Anna's Archive in Playwright
2. Searches for X
3. Grabs the mirror link for the best format (prefer EPUB)
4. Uses `curl` with the resolved URL to download to `~/ebooks/`
5. Confirms the file

The "one at a time" rule is because trying to queue multiple downloads in a Playwright session tends to confuse the page state. One book, one clean run.

## Recipe 6 -- structured data extraction from a form-heavy site

Matt's IRS workflow (visible in his `~/claude-os/irs-*.mjs` scripts): Playwright drives the IRS portal, navigates through their forms, captures PDFs and screenshots for each step. The scripts are direct Playwright -- no MCP -- because the flow is precise and repeatable. Same pattern works for any gov portal that doesn't have an API.

## Modes -- headless vs headed

By default Playwright MCP runs headless (no visible browser window). To see what's happening while debugging, ask Claude to run headed:

> "Run that in headed mode so I can watch."

Claude will pass the appropriate flag. Headed mode is slower but way easier to debug a flaky flow.

## Isolation

The `--isolated=true` flag on chrome-devtools means each call gets a fresh browser context (no cookies, no history). Playwright MCP defaults to isolated too. If you need a persistent session (e.g., logged into Gmail across multiple calls), you'd tell Claude to keep the browser open between steps rather than launching fresh each time.

## The main gotcha -- screenshots eat memory

Big screenshots or GIFs sent back through the MCP can bloat Claude's context. Matt has a feedback memory about this: *"NEVER batch-read images or read animated GIFs -- bricks the session with unrecoverable API errors."*

Rules of thumb:
- Screenshot only the portion you need (`browser_take_screenshot` supports element targeting)
- One screenshot per tool call, not ten in a batch
- If you're scraping visual content, save images to disk first, then read them one at a time

## Skills worth writing
Once you've used Playwright for anything twice, write a skill. A few ideas:

- `/grab-pdf` -- given a URL, download the PDF from it
- `/screenshot` -- given a URL, save a full-page screenshot to Desktop
- `/login` -- log into a specific portal and keep the session open
- `/scrape` -- given a URL + a CSS selector, return the text content

Each one is ~15 lines of Markdown in `~/.claude/commands/` and turns a 30-second prompt into a single word.

## Troubleshooting
- **"Browser not installed"** -- run `npx playwright install chromium` again
- **Page looks weird** -- add `browser_wait_for` before acting; pages often lazy-load
- **Clicks aren't landing** -- ask Claude to take a snapshot first to see what's actually rendered; the DOM might not match what you see
- **CAPTCHA blocks you** -- Playwright can't solve these. Log in once in a regular browser to establish a session, then reuse the session via cookies
- **Site detects automation** -- some sites fingerprint headless browsers. Try headed mode, or use `chrome-devtools` MCP on a real Chrome session instead

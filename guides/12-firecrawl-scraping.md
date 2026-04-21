# Firecrawl -- Web Scraping and API Documentation

## What Is Web Scraping?

Web scraping is pulling content from websites programmatically. Instead of manually reading a webpage, you send a tool to download and extract the text, data, or structure from it.

**Why it matters for AI workflows:**
- Download API documentation so Claude can learn how to use any service
- Extract data from websites (prices, listings, articles, etc.)
- Archive web content for offline processing
- Build datasets from public information

## What Is Firecrawl?

Firecrawl is a web scraping tool built specifically for AI use cases. It turns any webpage into clean, structured markdown that Claude can easily read and understand. Unlike basic scrapers, it:

- Handles JavaScript-heavy sites (SPAs, React apps)
- Converts pages to clean markdown (not raw HTML)
- Can crawl entire sites (follow links, scrape multiple pages)
- Handles authentication, rate limiting, and anti-bot measures
- Returns structured data you can feed directly to Claude

## Installing Firecrawl CLI

```bash
npm install -g firecrawl
```

Or use it without installing:
```bash
npx firecrawl scrape https://example.com
```

## Common Use Cases

### 1. Scrape API Documentation

This is the killer use case. Want to use a new API? Don't install a random MCP server. Instead:

```bash
# Scrape the API docs
npx firecrawl crawl https://docs.someservice.com/api --output api-docs.md
```

Then tell Claude:
```
Read api-docs.md and learn this API. I want to be able to [do X].
Build me the API calls and a reusable script for it.
```

Claude reads the docs, understands the endpoints, authentication, parameters, and builds working API calls. No MCP server needed.

### 2. Research and Competitive Analysis

```bash
# Scrape a competitor's pricing page
npx firecrawl scrape https://competitor.com/pricing --format markdown
```

### 3. Build a Knowledge Base

```bash
# Crawl an entire documentation site
npx firecrawl crawl https://docs.example.com --limit 50 --output docs/
```

This gives you a local copy of the entire site that Claude can reference anytime.

### 4. Extract Structured Data

```bash
# Scrape a page and extract specific data
npx firecrawl scrape https://example.com/products --extract '{"name": "string", "price": "number"}'
```

## The Firecrawl + Claude Code Workflow

This is the recommended pattern for integrating with any new service:

1. **Find the API docs** for the service you want to use
2. **Scrape them with Firecrawl:**
   ```
   Hey Claude, use firecrawl to scrape the API documentation at [URL].
   Save it locally so you can reference it.
   ```
3. **Have Claude learn the API:**
   ```
   Read those docs. I want to [describe what you need].
   Build me the API integration.
   ```
4. **Claude builds custom API calls** -- scripts, skills, or direct curl commands
5. **Save as a reusable skill** so you can invoke it anytime

### Why This Is Better Than Random MCP Servers

| | Firecrawl + Direct API | Random MCP Server |
|---|---|---|
| **Security** | You see every API call | Black box npm package |
| **Freshness** | Scrape latest docs anytime | May be outdated |
| **Flexibility** | Claude adapts to any API | Fixed tool interface |
| **Trust** | No third-party code | Running someone else's code |
| **Maintenance** | Zero -- just re-scrape | Must update npm package |

## Firecrawl vs. Other Options

### Firecrawl vs. curl
curl downloads raw HTML. Firecrawl converts it to clean markdown. For AI consumption, markdown is vastly better.

### Firecrawl vs. Playwright/Chrome DevTools
Playwright controls a full browser -- good for interacting with pages (clicking, filling forms). Firecrawl is for reading/extracting content. Use Playwright when you need to interact, Firecrawl when you need to read.

### Firecrawl vs. Exa
Exa is a search engine MCP. It finds pages. Firecrawl scrapes pages. They're complementary -- use Exa to find relevant URLs, then Firecrawl to extract the content.

## Self-Hosted vs. Cloud

Firecrawl can run:
- **Cloud API** (firecrawl.dev) -- easiest, needs API key, has free tier
- **Self-hosted** -- run your own instance via Docker for unlimited scraping

For getting started, the cloud API with a free tier is fine. If you're doing heavy scraping, self-host it on a VPS or your local machine.

## Install Locally with Docker

```bash
# Clone the repo
git clone https://github.com/mendableai/firecrawl.git
cd firecrawl

# Start with Docker Compose
docker compose up -d
```

Now you have a local Firecrawl instance at `http://localhost:3002`.

## The Research Power Stack: Firecrawl + Exa + Playwright

Each tool does something different. Together, they can get you almost anything on the internet.

| Tool | What It Does | Best For |
|------|-------------|----------|
| **Exa** | Searches the web intelligently | Finding the RIGHT pages (like Google but for AI) |
| **Firecrawl** | Scrapes and converts pages to clean text | Reading and extracting content from pages |
| **Playwright** | Controls a real browser | Interacting with pages (login, click, fill forms, screenshot) |
| **Claude Code (WebFetch)** | Built-in page fetcher | Quick one-off page reads (no install needed) |

### Example: Researching a New Tool

Say Jaden wants to integrate his construction project management tool with Claude:

1. **Exa finds it:** "Search for the API documentation for Buildertrend project management software"
2. **Firecrawl reads it:** "Scrape the full API docs at docs.buildertrend.com/api and save locally"
3. **Claude learns it:** "Read those docs. I want to pull all active projects and their status into a daily report"
4. **Claude builds it:** Creates API scripts, a daily report generator, and a reusable skill

Or say Matt wants to research competitors for a creative project:

1. **Exa searches:** "Find the top 10 video production companies in Nashville with pricing pages"
2. **Firecrawl extracts:** "Scrape all 10 pricing pages and extract their service offerings and prices"
3. **Claude analyzes:** "Compare all 10 and tell me where the gaps are in the market"

### What This Stack Can't Get

Very few things, honestly. But some limitations:
- **Paywalled content** (behind login walls) -- Playwright can handle some of these if you provide credentials
- **Apps that block scrapers aggressively** -- Some sites detect and block automated access
- **Real-time data** (stock prices, live feeds) -- Use APIs directly for these
- **Private/internal databases** -- Obviously can't scrape what's not on the web

For everything else, this stack covers it.

---

## Building Your Own Knowledge Bases

This is where things get really powerful. Instead of asking Claude the same questions over and over, you can build permanent knowledge bases that Claude (and other AI tools) can reference instantly.

Think of it like this: instead of Claude having to Google something every time you ask, it already has the answer sitting in a library on your computer.

### What Is a Knowledge Base?

A knowledge base is just a collection of information organized so an AI can find and use it quickly. There are three types, each with different strengths:

### Type 1: Raw Document Knowledge Base

**What it is:** A folder of markdown/text files that Claude can read directly.

**Think of it like:** A filing cabinet full of well-organized documents.

**Example:**
```
~/knowledge-bases/
  construction-codes/
    tn-building-codes-2024.md
    residential-requirements.md
    commercial-requirements.md
    inspection-checklists.md
  api-docs/
    buildertrend-api.md
    quickbooks-api.md
    procore-api.md
```

**How to build one:**
```
Hey Claude, use firecrawl to scrape the Tennessee building code documentation
at [URL]. Save everything into ~/knowledge-bases/construction-codes/.
Organize by topic.
```

**How to use it:**
```
Read my construction codes knowledge base and tell me what permits
I need for a residential addition in Putnam County.
```

**Best for:** Documentation, reference material, anything you'd normally Google. Fast to set up, easy to maintain, human-readable.

### Type 2: Vector Store (Semantic Search)

**What it is:** Your documents converted into numbers (called "embeddings") that capture the MEANING of the text. Stored in a database that can search by meaning, not just keywords.

**Think of it like:** Instead of searching a filing cabinet by folder labels, imagine you could just DESCRIBE what you're looking for and the right document flies out. "Find me anything about waterproofing foundations" returns results even if none of them use the word "waterproofing" -- because the AI understands the meaning.

**How it works (simplified):**
1. You have 1,000 documents about construction
2. An AI model reads each one and converts it to a list of numbers (an "embedding") that represents its meaning
3. Those numbers get stored in a special database (PostgreSQL with pgvector, or Supabase)
4. When you ask a question, your question also gets converted to numbers
5. The database finds the documents whose numbers are closest to your question's numbers
6. Those relevant documents get sent to Claude as context for answering

**Setting it up with PostgreSQL (local):**
```bash
# Already covered in guide 09 -- install Postgres + pgvector
brew install postgresql@16 pgvector
```

**Setting it up with Supabase (cloud):**
- Create a Supabase project
- Enable the `vector` extension
- Claude can build the tables and embedding pipeline for you

**Best for:** Large document collections (100+ docs), when keyword search isn't good enough, when you need "find me something LIKE this" capability.

**Real-world example for Jaden:** Dump all 5 construction companies' project documents, contracts, and specs into a vector store. Then ask: "Find me all projects where we had foundation issues" -- it finds them by meaning even if they say "structural concerns," "settling problems," or "grade beam failure."

### Type 3: Graph RAG (Knowledge Graph + Search)

**What it is:** Like a vector store, but it also understands RELATIONSHIPS between things. Not just "this document is about X" but "Person A manages Project B which uses Material C from Vendor D."

**Think of it like:** A detective's evidence board with photos, string connecting them, and notes on each connection. You can ask "who is connected to the Smith project?" and trace all the connections.

**How it works:**
1. Documents get processed into entities (people, places, projects, companies) and relationships (manages, supplies, located-at)
2. These get stored in a graph database (Neo4j) as nodes and edges
3. When you ask a question, it traverses the graph to find connected information
4. The relevant context gets sent to Claude

**Best for:** Business intelligence, understanding complex networks of people/projects/companies, meeting intelligence (who said what, who committed to what).

**Real-world example for Matt:** Track all client relationships, project histories, and referral chains. Ask: "Show me every project where the client was referred by someone who also referred another client" -- the graph traces those referral chains instantly.

### Which Should You Start With?

| You should start with... | If... |
|--------------------------|-------|
| **Raw documents** | You have < 50 documents and just want Claude to reference them |
| **Vector store** | You have 50+ documents and need semantic search |
| **Graph RAG** | You need to understand relationships between entities |

**Our recommendation:** Start with raw documents (just organized markdown files). Graduate to a vector store when you outgrow it. Add graph RAG when you need relationship intelligence.

---

## Tips

- **Rate limit yourself.** Don't hammer a site with 1,000 requests per second. Be respectful.
- **Check robots.txt.** Some sites explicitly disallow scraping. Respect that.
- **Cache results.** Save scraped content locally so you don't re-scrape the same pages.
- **Use `--limit` when crawling.** Set a page limit to avoid accidentally crawling an entire 10,000-page site.

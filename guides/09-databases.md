# Databases -- Postgres, Supabase, Neo4j

## Why You Need a Database

As you build automations and AI workflows, you'll need somewhere to store data persistently. Three main options, each for different use cases.

## Option 1: PostgreSQL (Local)

**What it is:** The most popular open-source relational database. Stores structured data in tables with rows and columns.

**When to use:** Storing business data, logs, user info, structured records.

**Install locally:**
```bash
brew install postgresql@16
brew services start postgresql@16
```

### Vector Storage (pgvector)

PostgreSQL has an extension called `pgvector` that lets you store AI embeddings -- numerical representations of text that enable semantic search. This is the foundation of RAG (Retrieval Augmented Generation).

**What this enables:**
- Search your documents by meaning, not just keywords
- "Find me all notes about construction scheduling" returns relevant results even if they don't contain those exact words
- Build AI assistants that can reference your own data

**Install pgvector:**
```bash
brew install pgvector
```

Then in PostgreSQL:
```sql
CREATE EXTENSION vector;
```

### Running on an External SSD

If you want to keep your database off your main drive (good for large datasets):

```bash
# Initialize a new database cluster on external SSD
initdb -D /Volumes/MySSD/postgres-data

# Start PostgreSQL using that data directory
pg_ctl -D /Volumes/MySSD/postgres-data -l /Volumes/MySSD/postgres-data/logfile start
```

## Option 2: Supabase (Cloud)

**What it is:** A hosted PostgreSQL database with a nice dashboard, authentication, file storage, and real-time features built in. Think of it as "Firebase but with PostgreSQL."

**When to use:** When you want a database without managing servers. Great for web apps, dashboards, and shared data.

**Key features:**
- PostgreSQL database (with pgvector support built in)
- REST API auto-generated from your tables
- File storage (images, documents, etc.)
- Authentication (user login/signup)
- Real-time subscriptions (live data updates)
- Dashboard UI for viewing/editing data

**Getting started:**
1. Sign up at https://supabase.com
2. Create a new project
3. Use the dashboard to create tables, or let Claude Code do it via the API

**When to use Supabase vs Local Postgres:**

| Scenario | Use Local | Use Supabase |
|----------|-----------|-------------|
| Personal experiments | Yes | Either |
| Building a web app others will use | No | Yes |
| Large datasets (10GB+) | Yes (cheaper) | Depends on plan |
| Need authentication/file storage | Probably not | Yes |
| Want zero server management | No | Yes |
| Need data accessible from anywhere | No | Yes |

**Cost:** Free tier is generous (500MB database, 1GB file storage). Paid plans start at $25/month.

## Option 3: Neo4j (Graph Database)

**What it is:** A graph database that stores data as nodes (things) and relationships (connections between things). Very different from tables.

**When to use:** When your data is about relationships -- who knows who, what depends on what, how things connect.

**Examples:**
- Meeting intelligence: Who attended what meetings, what topics were discussed, what decisions were made
- Knowledge graphs: How concepts relate to each other
- Business networks: Customers, suppliers, projects, employees and how they connect

**Install locally:**
```bash
brew install neo4j
neo4j start
```

Dashboard at http://localhost:7474

**Query language:** Neo4j uses Cypher (not SQL):
```cypher
// Find all people who attended meetings about "construction"
MATCH (p:Person)-[:ATTENDED]->(m:Meeting)
WHERE m.topic CONTAINS "construction"
RETURN p.name, m.title
```

## Recommendation for Getting Started

1. **Start with Supabase** (free, zero setup, accessible from anywhere)
2. **Add local Postgres** when you need vector search or large datasets
3. **Add Neo4j** when you have relationship-heavy data to model

Claude Code can help you set up all of these. Just ask it.

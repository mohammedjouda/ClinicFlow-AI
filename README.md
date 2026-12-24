# ClinicFlow AI

An automated, human-in-the-loop **WhatsApp AI Assistant for Medical, Dental & Aesthetic Clinics**, built with **n8n**, **PostgreSQL**, **Supabase (`pgvector`)**, and **Google Gemini**.

## Why ClinicFlow AI?
Clinics lose bookings and overwhelm reception teams with repetitive WhatsApp inquiries. **ClinicFlow AI** automates routine Q&A using Retrieval-Augmented Generation (RAG) while enforcing strict clinical and commercial safety guardrails—automatically pausing the bot and alerting staff when human judgment is required.

## Key Features
- **Modular 3-Workflow Architecture** (independent triggers, zero tight coupling)
- **Multimodal Intake**: Text, voice notes (`audio/ogg`), images (`jpeg/png/webp`), and PDFs (`<= 5 MB`)
- **Idempotency & Debouncing**: Deduplicates webhook retries and batches rapid consecutive messages
- **Clinical & Commercial Guardrails**: Keyword-gated handoffs with automatic `bot_paused` state and staff email alerts
- **Human-in-the-Loop Staff Form**: Tokenized reply form with optional AI rephrasing, one-click bot resume, and optional auto-save to the RAG knowledge base
- **Prompt Injection Protection**: Isolates untrusted input inside explicit XML context tags

## Repository Structure
```text
ClinicFlow-AI/
├── docs/
│   ├── 01-product-spec.md        # Scope, goals & non-goals
│   ├── 02-architecture.md        # Mermaid flow & workflow separation
│   └── 03-setup-guide.md         # Step-by-step deployment guide
├── database/
│   ├── schema.sql                # PostgreSQL tables & indexes
│   └── vector_store.sql          # Supabase pgvector setup & match_knowledge RPC
├── prompts/
│   ├── clinic-agent.md           # Main assistant system prompt
│   └── rephrase-agent.md         # Staff draft polishing prompt
├── config/
│   └── keywords.json             # Clinical & commercial escalation rules
├── workflows/
│   ├── 01-main-message-flow.json     # 56 nodes — WhatsApp intake, debounce, RAG & alerts
│   ├── 02-knowledge-ingestion.json   #  7 nodes — Upload clinic docs to Supabase
│   └── 03-staff-handoff-reply.json   # 17 nodes — Staff reply form & knowledge loop
├── tests/
│   └── test-cases.md             # 10 end-to-end verification scenarios
└── .env.example
```

## Quick Start
1. Run `database/schema.sql` and `database/vector_store.sql`.
2. Copy `.env.example` values into your n8n credentials and email builder nodes.
3. Import the three JSON files from `workflows/` into n8n.
4. Follow [docs/03-setup-guide.md](docs/03-setup-guide.md) and verify with [tests/test-cases.md](tests/test-cases.md).

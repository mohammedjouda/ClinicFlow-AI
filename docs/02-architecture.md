# ClinicFlow AI — System Architecture

ClinicFlow AI is decomposed into **three independent, single-responsibility n8n workflows** sharing PostgreSQL (state & handoffs) and Supabase `pgvector` (RAG knowledge base).

```mermaid
flowchart TD
    A["WhatsApp Trigger (Patient Message)"] --> B{"Is Media?"}
    B -- Yes --> C["Validate (<= 5MB, allowed MIME)"]
    C --> D["Gemini Multimodal (Transcribe Voice / Analyze Image / PDF)"]
    D --> E["Normalize & Upsert Patient/Message"]
    B -- No --> E
    E --> F{"Duplicate or Bot Paused?"}
    F -- Yes --> G["Skip / Throttled Pause Notice"]
    F -- No --> H["Wait & Debounce Check"]
    H --> I{"Emergency / Clinical Keywords?"}
    I -- Yes --> J["Create Handoff + Pause Bot + Safety Reply + Email Staff"]
    I -- No --> K{"Pricing / Policy Keywords?"}
    K -- Yes --> L["Create Escalation + Email Staff"]
    K -- No --> M["AI Agent (Gemini) + search_clinic_knowledge (RAG)"]
    M --> N["Send WhatsApp Reply & Save to PostgreSQL"]
```

## Workflow Separation
1. **`01-main-message-flow.json`**: Real-time WhatsApp message handling, media extraction, idempotency, debouncing, guardrails, RAG agent, and alert emails.
2. **`02-knowledge-ingestion.json`**: Form-triggered ingestion pipeline that extracts text from uploaded clinic PDFs/docs, chunks them (`2000` chars, `200` overlap), generates Gemini embeddings, and inserts into `knowledge_chunks`.
3. **`03-staff-handoff-reply.json`**: Tokenized staff reply form that loads the handoff context, optionally rephrases the reply with AI, sends it via WhatsApp, optionally resumes the bot, and optionally saves the answer back into Supabase as new knowledge.

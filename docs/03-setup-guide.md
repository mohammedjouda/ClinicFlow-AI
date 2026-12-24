# ClinicFlow AI — Setup Guide

## Prerequisites
- **n8n** instance (self-hosted or cloud) with HTTPS
- **WhatsApp Business Cloud API** app & permanent access token
- **PostgreSQL** database (or Supabase Postgres)
- **Supabase** project with `pgvector` enabled
- **Google Gemini API** key
- **Gmail OAuth2** credential for staff alert emails

## Step 1: Database Setup
1. Run `database/schema.sql` against your PostgreSQL database.
2. Run `database/vector_store.sql` in your Supabase SQL Editor.

## Step 2: Configure n8n Credentials
Create the following 6 credentials in n8n and map them inside each imported workflow:
- `whatsAppTriggerApi`
- `whatsAppApi`
- `postgres`
- `supabaseApi`
- `googlePalmApi`
- `gmailOAuth2`

## Step 3: Import the 3 Workflows
Import in order:
1. `workflows/02-knowledge-ingestion.json` — activate and upload your clinic FAQ / services PDF.
2. `workflows/03-staff-handoff-reply.json` — activate and note the form URL (`/form/staff-reply`).
3. `workflows/01-main-message-flow.json` — update `N8N_BASE_URL` and `STAFF_ALERT_EMAIL` in the email builder nodes, then activate.

## Step 4: Verify
Send a test WhatsApp message ("Hi", a clinic service question, and a test safety phrase like "severe tooth pain") to confirm routing, RAG retrieval, and email handoff alerts.

# ClinicFlow AI — Implementation Tasks

A step-by-step checklist to finalize **ClinicFlow AI** from repository cleanup to GitHub release and live deployment.

---

## Phase 1 — Repository & Spec Setup (Done)
- [x] Create project directory structure (`docs/`, `database/`, `prompts/`, `config/`, `workflows/`, `tests/`).
- [x] Add `.gitignore` and `.env.example`.
- [x] Write `docs/01-product-spec.md`, `docs/02-architecture.md`, and `docs/03-setup-guide.md`.
- [x] Add `database/schema.sql` and `database/vector_store.sql`.
- [x] Add `prompts/clinic-agent.md`, `prompts/rephrase-agent.md`, and `config/keywords.json`.
- [x] Split monolithic n8n workflow into 3 independent workflows (`01-main-message-flow.json`, `02-knowledge-ingestion.json`, `03-staff-handoff-reply.json`).
- [x] Fix `Get recent messages` SQL query to include `type`.
- [x] Add `tests/test-cases.md` and `README.md`.

---

## Phase 2 — Workflow Adaptation & Cleanup (Done)
- [x] **Inject Main System Prompt**: Copy `prompts/clinic-agent.md` into the `AI Agent1` node inside `workflows/01-main-message-flow.json`.
- [x] **Inject Rephrase Prompt**: Copy `prompts/rephrase-agent.md` into the `Rephrase reply` node inside `workflows/03-staff-handoff-reply.json`.
- [x] **Update Guardrail Keywords**: Replace Arabic regexes in `Health keywords?` and `Business keywords?` with patterns from `config/keywords.json`.
- [x] **Translate Remaining Copy**: Update WhatsApp safety messages, pause notices, welcome messages, and email HTML templates to English.
- [x] **Rename Leftover Nodes**:
  - `AI Agent1` → `Clinic AI Agent`
  - `Coach reply form` → `Staff reply form`
  - `Send safety message1` → `Send fallback safety message`
  - `First time?1` → `First time patient?`
  - `Send a message` → `Send staff alert email`
  - `Code in JavaScript1` → `Chunk markdown sections`
- [x] **Sanitize Placeholders**: Verify no real emails, domains, or tokens exist in any JSON file; use `your-n8n-domain.example.com` and `reception@clinicflow.example.com`.

---

## Phase 3 — Git History & GitHub Publish
- [ ] Run `git init` inside `D:\Projects\n8n\ClinicFlow-AI`.
- [ ] Commit feature-by-feature in order:
  1. `chore: initialize repository structure and product specification`
  2. `docs: add system architecture diagram and setup guide`
  3. `feat(db): add PostgreSQL schema and Supabase pgvector setup`
  4. `feat(ai): craft clinic assistant prompts and safety keyword rules`
  5. `feat(workflows): add knowledge ingestion workflow for clinic docs`
  6. `feat(workflows): add main WhatsApp flow with debounce, multimodal & RAG`
  7. `feat(workflows): add staff handoff & human-in-the-loop reply workflow`
  8. `docs(test): add end-to-end test scenarios and polish README`
- [ ] Create an empty `ClinicFlow-AI` repository on GitHub.
- [ ] Add `origin` remote and run `git push -u origin main`.

---

## Phase 4 — Infrastructure & Credentials Setup
- [ ] Execute `database/schema.sql` in PostgreSQL.
- [ ] Execute `database/vector_store.sql` in Supabase SQL Editor.
- [ ] Create and configure the 6 credentials in n8n:
  - [ ] `whatsAppTriggerApi`
  - [ ] `whatsAppApi`
  - [ ] `postgres`
  - [ ] `supabaseApi`
  - [ ] `googlePalmApi`
  - [ ] `gmailOAuth2`
- [ ] Import and activate all 3 workflows in order:
  1. `workflows/02-knowledge-ingestion.json`
  2. `workflows/03-staff-handoff-reply.json`
  3. `workflows/01-main-message-flow.json`
- [ ] Update `N8N_BASE_URL` and `STAFF_ALERT_EMAIL` inside the alert email builder nodes.

---

## Phase 5 — Knowledge Seeding & End-to-End Testing
- [ ] Upload a sample clinic FAQ / services PDF through the knowledge ingestion form.
- [ ] Run all 10 scenarios in `tests/test-cases.md`:
  - [ ] T1 Greeting
  - [ ] T2 RAG Service FAQ
  - [ ] T3 Idempotency (duplicate `wa_message_id`)
  - [ ] T4 Debounce (rapid consecutive messages)
  - [ ] T5 Multimodal Voice Note (`audio/ogg`)
  - [ ] T6 Multimodal Image / PDF
  - [ ] T7 Clinical Safety Handoff
  - [ ] T8 Business / Pricing Escalation
  - [ ] T9 Staff Reply Form + AI Rephrase + Bot Resume + Save to Knowledge
  - [ ] T10 Prompt Injection Resilience

---

## Phase 6 — Optional Post-MVP Enhancements
- [ ] Add a dedicated n8n Error Workflow for global failure notifications.
- [ ] Add calendar/booking integration (Cal.com / Google Calendar / EHR API).
- [ ] Add automated conversation summarization cron job for `conversation_summary`.

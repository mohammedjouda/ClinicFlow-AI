# ClinicFlow AI — Product Specification

## 1. Overview
**ClinicFlow AI** is an automated, human-in-the-loop WhatsApp assistant built for medical clinics, dental centers, and aesthetic practices. It handles routine patient inquiries 24/7 using Retrieval-Augmented Generation (RAG), processes multimodal messages (voice notes, images, and PDFs), enforces strict clinical and commercial safety guardrails, and escalates sensitive cases directly to clinic staff.

## 2. Problem Statement
Clinic reception teams spend hours answering repetitive WhatsApp messages (services, opening hours, pre/post-procedure prep, location, and basic booking questions). Slow or inconsistent replies lead to missed bookings, while fully unguarded chatbots pose medical and pricing liability risks.

## 3. Core Capabilities (MVP Scope)
1. **Multimodal Intake**: Supports text, voice notes (`audio/ogg`), images (`jpeg/png/webp`), and PDF documents (`<= 5 MB`).
2. **Idempotency & Debouncing**: Deduplicates WhatsApp webhook retries via `wa_message_id` and batches rapid consecutive messages before invoking the LLM.
3. **Knowledge-Grounded Replies (RAG)**: Answers clinic questions strictly from uploaded documentation stored in Supabase (`pgvector`).
4. **Safety & Business Guardrails**:
   - **Clinical/Emergency Keywords** (severe pain, bleeding, swelling, allergic reaction, chest pain, etc.) trigger an immediate safety response, pause the bot (`bot_paused = true`), create a handoff ticket, and email staff.
   - **Commercial/Policy Keywords** (exact pricing, insurance claims, refunds, cancellations, guarantees) escalate to reception without guessing.
5. **Human-in-the-Loop Handoff**: Staff receive an email alert with conversation context, a direct WhatsApp link, and a tokenized web form (`/form/staff-reply`) to reply, optionally rephrase via AI, resume the bot, or save the answer into the knowledge base.

## 4. Non-Goals (Out of Scope)
- Medical diagnosis or interpreting lab results/X-rays.
- Prescribing medications or dosages.
- Processing live payments or direct EHR/EMR writes (planned for v2).

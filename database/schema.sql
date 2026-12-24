-- ClinicFlow AI — PostgreSQL Schema
-- Stores patients, conversation history, summaries, and staff handoff tickets.

CREATE TABLE IF NOT EXISTS customers (
  id BIGSERIAL PRIMARY KEY,
  phone_e164 TEXT UNIQUE NOT NULL,
  name TEXT,
  type TEXT DEFAULT 'new',          -- 'new' | 'returning' | 'vip'
  plan TEXT,                        -- Active care/treatment package (optional)
  bot_paused BOOLEAN NOT NULL DEFAULT false,
  last_pause_notice_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS customer_profile (
  customer_id BIGINT PRIMARY KEY REFERENCES customers(id) ON DELETE CASCADE,
  known_conditions TEXT,            -- Allergies, sensitivities, or known medical notes
  notes TEXT,                       -- Internal staff notes
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS messages (
  id BIGSERIAL PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  wa_message_id TEXT UNIQUE,
  direction TEXT NOT NULL CHECK (direction IN ('in', 'out')),
  type TEXT NOT NULL DEFAULT 'text', -- 'text' | 'audio' | 'image' | 'document' | 'staff' | 'bot'
  content TEXT NOT NULL DEFAULT '',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_messages_customer_created
  ON messages (customer_id, created_at DESC);

CREATE TABLE IF NOT EXISTS conversation_summary (
  customer_id BIGINT PRIMARY KEY REFERENCES customers(id) ON DELETE CASCADE,
  summary TEXT NOT NULL DEFAULT '',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS handoffs (
  id BIGSERIAL PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  token UUID NOT NULL DEFAULT gen_random_uuid(),
  reason TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('open', 'resolved')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  resolved_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_handoffs_open
  ON handoffs (customer_id, status) WHERE status = 'open';

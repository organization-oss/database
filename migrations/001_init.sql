-- Generic events and state store for games and tools.
CREATE TABLE IF NOT EXISTS states (
  scope TEXT NOT NULL CHECK (scope IN ('games', 'tools')),
  namespace TEXT NOT NULL,
  collection TEXT NOT NULL,
  subject_id TEXT NOT NULL,
  state JSONB NOT NULL DEFAULT '{}'::jsonb,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (scope, namespace, collection, subject_id)
);

CREATE TABLE IF NOT EXISTS events (
  id BIGSERIAL PRIMARY KEY,
  scope TEXT NOT NULL CHECK (scope IN ('games', 'tools')),
  namespace TEXT NOT NULL,
  collection TEXT NOT NULL,
  subject_id TEXT NOT NULL,
  kind TEXT NOT NULL,
  occurred_at TIMESTAMPTZ NOT NULL,
  payload JSONB NOT NULL DEFAULT '{}'::jsonb,
  idempotency_key TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (scope, namespace, collection, subject_id, idempotency_key)
);

CREATE INDEX IF NOT EXISTS events_lookup ON events (scope, namespace, collection, subject_id, kind, occurred_at);

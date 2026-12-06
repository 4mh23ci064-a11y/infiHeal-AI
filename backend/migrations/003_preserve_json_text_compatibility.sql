-- Preserve the current Python service's JSON-as-text contract.
-- The SQLite service writes json.dumps(...) strings and reads them with json.loads(...).
-- Apply after 001_supabase_postgres_schema.sql and before switching the backend.
-- USING column::text preserves any existing JSONB values as valid JSON text.

ALTER TABLE patient_profiles
    ALTER COLUMN profile_json TYPE TEXT USING profile_json::text;

ALTER TABLE triage_history
    ALTER COLUMN result_json TYPE TEXT USING result_json::text;

ALTER TABLE doctor_handoffs
    ALTER COLUMN handoff_json TYPE TEXT USING handoff_json::text;

ALTER TABLE saved_places
    ALTER COLUMN place_json TYPE TEXT USING place_json::text;

ALTER TABLE analytics_events
    ALTER COLUMN metadata_json TYPE TEXT USING metadata_json::text;

-- Private avatar storage for infiHeal AI.
-- Apply in Supabase SQL Editor after 001_supabase_postgres_schema.sql.
-- Files are private; the backend must authorize access and issue signed URLs
-- or proxy downloads after checking the authenticated user.

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'user-avatars',
  'user-avatars',
  false,
  2097152,
  ARRAY['image/png', 'image/jpeg', 'image/webp']
)
ON CONFLICT (id) DO UPDATE
SET public = false,
    file_size_limit = 2097152,
    allowed_mime_types = ARRAY['image/png', 'image/jpeg', 'image/webp'];

-- No public SELECT policy is intentionally created.
-- Keep Storage service-role credentials server-side only.

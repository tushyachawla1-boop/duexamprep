/*
# Create resources table (single-tenant, no auth)

1. New Tables
- `resources`
- `id` (uuid, primary key)
- `course` (text, not null) - programme slug: 'eco-hons' or 'bcom-hons'
- `title` (text, not null) - display name of the resource
- `description` (text) - short note about what the resource contains
- `category` (text, not null) - one of: lectures, notes, pyqs, books, assignments, drive
- `url` (text, not null) - the link (Google Drive, Reddit, YouTube etc.)
- `sort_order` (integer, default 0) - ordering within a course
- `created_at` (timestamp)

2. Security
- Enable RLS on `resources`.
- Grant SELECT to `anon` + `authenticated` so the public site can read links.
- Allow anon + authenticated read-only because the data is intentionally public,
  curated content.
*/

CREATE TABLE IF NOT EXISTS resources (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  course text NOT NULL,
  title text NOT NULL,
  description text,
  category text NOT NULL DEFAULT 'notes',
  url text NOT NULL,
  sort_order integer NOT NULL DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS resources_course_idx ON resources (course);

ALTER TABLE resources ENABLE ROW LEVEL SECURITY;

GRANT SELECT ON resources TO anon, authenticated;

DROP POLICY IF EXISTS "Public read resources" ON resources;
CREATE POLICY "Public read resources" ON resources
FOR SELECT
TO anon, authenticated
USING (true);

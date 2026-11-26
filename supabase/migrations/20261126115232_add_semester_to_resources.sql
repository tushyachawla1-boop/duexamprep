/*
# Add semester-wise structure to resources

1. Modified Tables
- `resources`: adds `semester` (integer, not null, default 1) so resources can be
  grouped under "Semester 1", "Semester 2", etc. for each course.
2. Data changes
- Relabels the lectures entry to "YouTube Lectures" (no source mention).
- Retargets the Sem 1 pack entry as the Handwritten Notes resource.
- Adds a PYQs entry for Economics (Hons) Semester 1 pointing to the same drive.
- BCom (Hons) drive entry assigned to Semester 1.
3. Security
- No change: read-only public access as before.
*/

ALTER TABLE resources ADD COLUMN IF NOT EXISTS semester integer NOT NULL DEFAULT 1;

UPDATE resources
SET title = 'YouTube Lectures',
    description = 'Curated YouTube playlists for complete syllabus coverage.'
WHERE course = 'eco-hons' AND category = 'lectures';

UPDATE resources
SET title = 'Handwritten Notes & Study Material',
    category = 'notes',
    description = 'Drive folder with handwritten notes, books and assignments for Semester 1.'
WHERE course = 'eco-hons' AND category = 'drive' AND sort_order = 1;

INSERT INTO resources (course, title, description, category, url, sort_order, semester)
SELECT 'eco-hons', 'Previous Year Questions', 'PYQs for Semester 1, included in the shared drive folder.', 'pyqs', url, 3, 1
FROM resources
WHERE course = 'eco-hons' AND category = 'notes'
LIMIT 1;

UPDATE resources
SET semester = 1,
    sort_order = CASE
      WHEN course = 'eco-hons' AND category = 'lectures' THEN 1
      WHEN course = 'eco-hons' AND category = 'notes' THEN 2
      WHEN course = 'eco-hons' AND category = 'pyqs' THEN 3
      WHEN course = 'eco-hons' AND category = 'drive' THEN 4
      ELSE 1
    END
WHERE semester IS NULL OR semester <> 1 OR sort_order > 4;

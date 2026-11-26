/*
# Add subject grouping to resources (UniCheatSheet-style structure)

1. Modified Tables
- `resources`: adds `subject` (text, nullable). Resources sharing the same course,
  semester and subject belong to one subject card in the UI. Rows with no subject
  are "general" resources for the semester (e.g. the complete pack, playlists).
2. Data changes
- Tags the Micro, Macro and Advanced MME folders with their subject names.
- Points the Eco Hons PYQs entry at the updated drive link.
3. Security
- No change: read-only public access as before.
*/

ALTER TABLE resources ADD COLUMN IF NOT EXISTS subject text;

UPDATE resources
SET subject = 'Intermediate Microeconomics 1'
WHERE course = 'eco-hons' AND title = 'Intermediate Microeconomics 1';

UPDATE resources
SET subject = 'Intermediate Macroeconomics 1'
WHERE course = 'eco-hons' AND title = 'Intermediate Macroeconomics 1';

UPDATE resources
SET subject = 'Advanced MME'
WHERE course = 'eco-hons' AND title = 'Advanced MME';

UPDATE resources
SET url = 'https://drive.google.com/drive/folders/1Qrv3zY-LBmRNDfmE90uJ9uHbiNkGnBmF?usp=drive_link'
WHERE course = 'eco-hons' AND category = 'pyqs';

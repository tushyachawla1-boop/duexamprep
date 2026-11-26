# Project memory

## Product intent & audience

- Resource hub for Delhi University (DU) students' exam preparation.
- Aggregates handwritten notes, YouTube playlists, PYQs, books, and assignments for syllabus completion.
- Currently serves two programmes: Economics (Hons) and BCom (Hons).
- Eco Hons Sem 1 resources include Lectures, Notes, PYQs, Books, Assignments; subject folders: Intermediate Microeconomics 1, Intermediate Macroeconomics 1, Advanced MME.
- Audience: DU students (primarily juniors) across semesters.

## Brand personality & voice

- Student-friendly, approachable, slightly casual academic tone.
- Clear, organized, no-nonsense presentation of study materials.

## Visual design & UX direction

- Dark mode preferred; clean, simple UI.
- Emerald accent color on dark background.
- Card-based layout for individual resources.
- Tab-based navigation to switch between programmes (Eco Hons / BCom Hons).
- Search bar for filtering by subject or resource name.
- Smooth hover effects on resource cards.
- Resources grouped under labels: "YouTube Lectures", "Handwritten Notes", "Drive Folder".

## Decisions, constraints & rationale

- Framework: Vite + React with Tailwind CSS, lucide-react icons, `@/` path alias.
- Resource links stored in Supabase database table so new semesters/subjects can be added without UI changes.
- Reddit thread used as source for YouTube lecture material (Eco Hons).
- All content aligned to Delhi University curriculum.

## Open questions & assumptions

- Google Drive links need manual verification (couldn't be validated from build environment).
- Future expansion likely: more semesters, more programmes beyond Eco Hons and BCom Hons.
- No confirmation yet on whether notes are truly "handwritten" or mixed digital content.
- Link health / access permissions on shared Drive folders unverified.
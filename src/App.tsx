import { useEffect, useMemo, useState } from 'react';
import {
  FolderOpen,
  GraduationCap,
  Link2,
  Search,
  Loader2,
  AlertCircle,
} from 'lucide-react';
import { supabase, type Resource } from '@/lib/supabase';

const COURSES = [
  {
    slug: 'eco-hons',
    name: 'Economics (Hons)',
    short: 'Eco Hons',
    blurb: 'Every semester in one drive folder — notes, playlists, PYQs and more.',
  },
  {
    slug: 'bcom-hons',
    name: 'BCom (Hons)',
    short: 'BCom Hons',
    blurb: 'Every semester in one drive folder — notes, playlists, PYQs and more.',
  },
] as const;

function App() {
  const [resources, setResources] = useState<Resource[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [activeCourse, setActiveCourse] = useState<string>('eco-hons');
  const [query, setQuery] = useState('');

  useEffect(() => {
    async function load() {
      const { data, error: err } = await supabase
        .from('resources')
        .select('id, course, title, description, category, url, sort_order, semester')
        .order('sort_order', { ascending: true });
      if (err) {
        setError('Could not load resources. Please refresh and try again.');
      } else {
        setResources(data ?? []);
      }
      setLoading(false);
    }
    load();
  }, []);

  const semesters = useMemo(
    () =>
      resources
        .filter((r) => {
          if (r.course !== activeCourse) return false;
          const q = query.trim().toLowerCase();
          if (!q) return true;
          return (
            r.title.toLowerCase().includes(q) ||
            (r.description ?? '').toLowerCase().includes(q)
          );
        })
        .sort((a, b) => a.semester - b.semester),
    [resources, activeCourse, query],
  );

  return (
    <div className="min-h-screen bg-zinc-950 text-zinc-100 antialiased">
      {/* subtle background glow */}
      <div className="pointer-events-none fixed inset-0 overflow-hidden">
        <div className="absolute -top-40 left-1/2 h-96 w-[42rem] -translate-x-1/2 rounded-full bg-emerald-500/10 blur-3xl" />
      </div>

      <header className="relative border-b border-zinc-800/80">
        <div className="mx-auto max-w-5xl px-6 py-12 sm:py-16">
          <div className="flex items-center gap-3">
            <span className="flex h-10 w-10 items-center justify-center rounded-xl bg-emerald-500/10 ring-1 ring-emerald-500/30">
              <GraduationCap className="h-5 w-5 text-emerald-400" />
            </span>
            <span className="text-sm font-medium tracking-wide text-zinc-400">
              DU Exam Prep Hub
            </span>
          </div>
          <h1 className="mt-6 text-3xl font-semibold leading-tight tracking-tight sm:text-5xl">
            Pick your semester,
            <span className="text-emerald-400"> get everything</span>
          </h1>
          <p className="mt-4 max-w-2xl text-base leading-relaxed text-zinc-400">
            Handwritten notes and YouTube playlists for syllabus completion, made by
            seniors for Delhi University students.
          </p>
        </div>
      </header>

      <main className="relative mx-auto max-w-5xl px-6 pb-24">
        {/* course tabs */}
        <div className="sticky top-0 z-10 -mx-6 border-b border-zinc-800/60 bg-zinc-950/80 px-6 py-4 backdrop-blur">
          <div className="flex flex-wrap items-center gap-2">
            {COURSES.map((course) => (
              <button
                key={course.slug}
                onClick={() => setActiveCourse(course.slug)}
                className={`rounded-full px-4 py-2 text-sm font-medium transition-colors ${
                  activeCourse === course.slug
                    ? 'bg-emerald-500 text-zinc-950'
                    : 'bg-zinc-800/60 text-zinc-300 hover:bg-zinc-800 hover:text-zinc-100'
                }`}
              >
                {course.short}
              </button>
            ))}
          </div>
        </div>

        {loading ? (
          <div className="flex items-center justify-center gap-2 py-24 text-zinc-400">
            <Loader2 className="h-5 w-5 animate-spin" />
            <span>Loading resources...</span>
          </div>
        ) : error ? (
          <div className="mt-10 flex items-center gap-3 rounded-2xl border border-red-500/30 bg-red-500/5 p-5 text-sm text-red-300">
            <AlertCircle className="h-5 w-5 shrink-0" />
            <span>{error}</span>
          </div>
        ) : (
          <>
            {COURSES.filter((c) => c.slug === activeCourse).map((course) => (
              <p key={course.slug} className="mt-8 text-sm leading-relaxed text-zinc-400">
                {course.blurb}
              </p>
            ))}

            {/* search */}
            <div className="mt-6">
              <div className="relative">
                <Search className="pointer-events-none absolute left-4 top-1/2 h-4 w-4 -translate-y-1/2 text-zinc-500" />
                <input
                  type="text"
                  value={query}
                  onChange={(e) => setQuery(e.target.value)}
                  placeholder="Search semester..."
                  className="w-full rounded-2xl border border-zinc-800 bg-zinc-900/60 py-3.5 pl-11 pr-4 text-sm text-zinc-100 placeholder:text-zinc-500 outline-none transition-colors focus:border-emerald-500/50 focus:ring-2 focus:ring-emerald-500/20"
                />
              </div>
            </div>

            {/* semester grid */}
            {semesters.length === 0 ? (
              <p className="mt-16 text-center text-sm text-zinc-500">
                No semesters match your search.
              </p>
            ) : (
              <div className="mt-8 grid gap-4 sm:grid-cols-2">
                {semesters.map((resource) => (
                  <a
                    key={resource.id}
                    href={resource.url}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="group flex items-center gap-4 rounded-2xl border border-zinc-800/80 bg-zinc-900/40 p-6 transition-all hover:-translate-y-0.5 hover:border-emerald-500/40 hover:bg-zinc-900"
                  >
                    <span className="flex h-12 w-12 shrink-0 items-center justify-center rounded-xl bg-zinc-800/80 ring-1 ring-zinc-700/50 transition-colors group-hover:bg-emerald-500/10 group-hover:ring-emerald-500/30">
                      <FolderOpen className="h-6 w-6 text-zinc-300 transition-colors group-hover:text-emerald-400" />
                    </span>
                    <span className="min-w-0 flex-1">
                      <span className="block text-lg font-semibold tracking-tight text-zinc-100">
                        {resource.title}
                      </span>
                      {resource.description && (
                        <span className="mt-1 block text-sm leading-relaxed text-zinc-400">
                          {resource.description}
                        </span>
                      )}
                    </span>
                    <Link2 className="h-4 w-4 shrink-0 text-zinc-600 transition-all group-hover:text-emerald-400" />
                  </a>
                ))}
              </div>
            )}
          </>
        )}
      </main>

      <footer className="relative border-t border-zinc-800/80">
        <div className="mx-auto max-w-5xl px-6 py-8 text-sm text-zinc-500">
          Made by seniors, for juniors. Links follow the official Delhi University
          syllabus.
        </div>
      </footer>
    </div>
  );
}

export default App;

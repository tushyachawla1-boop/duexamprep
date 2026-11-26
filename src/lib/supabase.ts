import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL as string;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string;

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

export type Resource = {
  id: string;
  course: string;
  title: string;
  description: string | null;
  category: string;
  url: string;
  sort_order: number;
  semester: number;
};

import { supabase } from "@/lib/supabaseClient";

// Defensive fetchers: never throw during render/build. If Supabase isn't
// configured yet, the site still renders with empty sections.
function ready() {
  return Boolean(
    process.env.NEXT_PUBLIC_SUPABASE_URL &&
      process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
  );
}

export async function getPosts() {
  if (!ready()) return [];
  const { data, error } = await supabase
    .from("posts")
    .select("*")
    .order("pinned", { ascending: false })
    .order("created_at", { ascending: false });
  if (error) return [];
  return data || [];
}

export async function getCommittee() {
  if (!ready()) return [];
  const { data, error } = await supabase
    .from("committee_members")
    .select("*")
    .order("sort_order", { ascending: true });
  if (error) return [];
  return data || [];
}

export async function getMedia() {
  if (!ready()) return [];
  const { data, error } = await supabase
    .from("media")
    .select("*")
    .order("created_at", { ascending: false });
  if (error) return [];
  return data || [];
}

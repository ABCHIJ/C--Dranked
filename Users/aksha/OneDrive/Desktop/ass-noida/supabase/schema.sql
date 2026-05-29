-- ============================================================================
-- Asam Sahitya Sabha, Noida Branch — Database schema + seed data
-- Run this in the Supabase Dashboard > SQL Editor (paste & Run).
-- Safe to re-run: it drops and recreates the tables.
-- ============================================================================

-- ---------- COMMITTEE MEMBERS ----------
drop table if exists public.committee_members cascade;
create table public.committee_members (
  id          uuid primary key default gen_random_uuid(),
  group_name  text not null,            -- e.g. 'Advisors', 'Office Bearers', 'Coordinators', 'Executive Members'
  title       text,                     -- e.g. 'President' (null/blank for plain members)
  name        text not null,
  sort_order  int  not null default 0,
  created_at  timestamptz not null default now()
);

-- ---------- POSTS / ANNOUNCEMENTS ----------
drop table if exists public.posts cascade;
create table public.posts (
  id          uuid primary key default gen_random_uuid(),
  title       text not null,
  body        text not null,
  pinned      boolean not null default false,
  created_at  timestamptz not null default now()
);

-- ---------- MEDIA / GALLERY ----------
drop table if exists public.media cascade;
create table public.media (
  id           uuid primary key default gen_random_uuid(),
  url          text not null,           -- public URL of the image
  storage_path text,                    -- path inside the 'media' storage bucket (for deletes)
  caption      text,
  created_at   timestamptz not null default now()
);

-- ============================================================================
-- ROW LEVEL SECURITY
-- Public (anon) key may only READ. All writes happen server-side through the
-- service-role key, which bypasses RLS — so we add NO write policies here.
-- ============================================================================
alter table public.committee_members enable row level security;
alter table public.posts             enable row level security;
alter table public.media             enable row level security;

create policy "public read committee" on public.committee_members for select using (true);
create policy "public read posts"     on public.posts             for select using (true);
create policy "public read media"     on public.media             for select using (true);

-- ============================================================================
-- STORAGE BUCKET for gallery images (public read)
-- ============================================================================
insert into storage.buckets (id, name, public)
values ('media', 'media', true)
on conflict (id) do update set public = true;

-- Allow anyone to read files in the 'media' bucket (uploads are server-side only).
drop policy if exists "public read media bucket" on storage.objects;
create policy "public read media bucket"
  on storage.objects for select
  using (bucket_id = 'media');

-- ============================================================================
-- SEED: current executive committee (from the official letterhead)
-- ============================================================================
insert into public.committee_members (group_name, title, name, sort_order) values
  -- Advisors
  ('Advisors', null, 'Arin Bordoloi', 1),
  ('Advisors', null, 'Arupjyoti Das', 2),
  ('Advisors', null, 'Bikas Jyoti Hazarika', 3),
  ('Advisors', null, 'Mohini Bora', 4),
  ('Advisors', null, 'Premadip Bordoloi', 5),
  ('Advisors', null, 'Romen Dutta', 6),
  ('Advisors', null, 'Shanti Narayan Deka', 7),
  -- Office Bearers
  ('Office Bearers', 'President', 'Dr Pradip Kumar Sarmah', 1),
  ('Office Bearers', 'Vice-President', 'Gada Lal Das', 2),
  ('Office Bearers', 'General Secretary', 'Udoy Bhaskar Borah', 3),
  ('Office Bearers', 'Assistant Secretary', 'Pankaj Protim Bordoloi', 4),
  ('Office Bearers', 'Treasurer', 'Syed Afzal Hussain', 5),
  ('Office Bearers', 'Magazine Secretary', 'Padmaja Rajkhowa', 6),
  ('Office Bearers', 'Organizational Secretary', 'Kamalesh Medhi', 7),
  -- Coordinators
  ('Coordinators', 'Women''s Wing', 'Barnali Deka Das', 1),
  ('Coordinators', 'Children''s Wing', 'Priyanka Ponkhi Saikia', 2),
  ('Coordinators', 'Youth Wing', 'Monsumi Dutta', 3),
  -- Executive Members
  ('Executive Members', null, 'Anjan Das', 1),
  ('Executive Members', null, 'Aruna Das', 2),
  ('Executive Members', null, 'Dr Manas Kumar Sharma', 3),
  ('Executive Members', null, 'Dr Til Prasad Sarma', 4),
  ('Executive Members', null, 'Dr Pranab Jyoti Patar', 5),
  ('Executive Members', null, 'Mintoo Hazarika', 6),
  ('Executive Members', null, 'Mitalee Das', 7),
  ('Executive Members', null, 'Ranjumoni Barman', 8),
  ('Executive Members', null, 'Ratneswar Das', 9),
  ('Executive Members', null, 'Rituparna Khound', 10),
  ('Executive Members', null, 'Yasmin Rahman', 11);

insert into public.posts (title, body, pinned) values
  ('Welcome to the Asam Sahitya Sabha, Noida Branch',
   'We are delighted to launch the official website of our Noida Branch. Stay tuned here for announcements, event notices, and updates on our literary and cultural activities.',
   true);

-- Shared public mood board for the homepage.
-- Run this script in the Supabase SQL Editor for your project.

create table if not exists public.mood_entries (
  id uuid primary key default gen_random_uuid(),
  rating smallint not null check (rating between 1 and 5),
  message text not null default '' check (char_length(message) <= 200),
  created_at timestamptz not null default now()
);

alter table public.mood_entries enable row level security;

grant select, insert on public.mood_entries to anon, authenticated;

drop policy if exists "Anyone can read mood entries" on public.mood_entries;
create policy "Anyone can read mood entries"
  on public.mood_entries
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Anyone can add valid mood entries" on public.mood_entries;
create policy "Anyone can add valid mood entries"
  on public.mood_entries
  for insert
  to anon, authenticated
  with check (
    rating between 1 and 5
    and char_length(message) <= 200
  );

-- No public update or delete policy is created. Remove inappropriate entries
-- from the Supabase Table Editor if moderation is needed.


-- Waypoint: database setup for sign-in and sync.
-- Paste this whole file into Supabase → SQL Editor → New query, then click Run.

create table if not exists public.items (
  user_id    uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  id         text        not null,
  body       jsonb       not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

-- Row Level Security: each signed-in student can only see and change their own entries.
alter table public.items enable row level security;

drop policy if exists "Read own items"   on public.items;
drop policy if exists "Insert own items" on public.items;
drop policy if exists "Update own items" on public.items;
drop policy if exists "Delete own items" on public.items;

create policy "Read own items"   on public.items for select to authenticated using (auth.uid() = user_id);
create policy "Insert own items" on public.items for insert to authenticated with check (auth.uid() = user_id);
create policy "Update own items" on public.items for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Delete own items" on public.items for delete to authenticated using (auth.uid() = user_id);

grant select, insert, update, delete on public.items to authenticated;

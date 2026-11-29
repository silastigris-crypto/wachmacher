-- Wachmacher: Datenbank für Konten einrichten
-- In Supabase: links "SQL Editor" → "New query" → alles hier einfügen → "Run".
-- Kann gefahrlos mehrmals ausgeführt werden.

-- 1) Wecker jedes Nutzers (ein Eintrag pro Konto)
create table if not exists public.user_data (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  alarms     jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.user_data enable row level security;

drop policy if exists "user_data lesen"   on public.user_data;
drop policy if exists "user_data anlegen" on public.user_data;
drop policy if exists "user_data ändern"  on public.user_data;
create policy "user_data lesen"   on public.user_data for select to authenticated using (auth.uid() = user_id);
create policy "user_data anlegen" on public.user_data for insert to authenticated with check (auth.uid() = user_id);
create policy "user_data ändern"  on public.user_data for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- 2) Liste der hochgeladenen Lieder
create table if not exists public.songs (
  id         text primary key,
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name       text not null,
  size       bigint not null default 0,
  mime       text,
  path       text not null,
  created_at timestamptz not null default now()
);
alter table public.songs enable row level security;

drop policy if exists "songs eigene" on public.songs;
create policy "songs eigene" on public.songs for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Zugriff über die App erlauben (nur für angemeldete Nutzer; die Regeln oben begrenzen auf eigene Daten)
grant usage on schema public to authenticated;
grant select, insert, update on public.user_data to authenticated;
grant select, insert, update, delete on public.songs to authenticated;

-- 3) Privater Speicher für die Musikdateien (jeder Nutzer nur sein eigener Ordner)
insert into storage.buckets (id, name, public, file_size_limit)
values ('music', 'music', false, 52428800)   -- max. 50 MB pro Lied
on conflict (id) do nothing;

drop policy if exists "music lesen"     on storage.objects;
drop policy if exists "music hochladen" on storage.objects;
drop policy if exists "music ändern"    on storage.objects;
drop policy if exists "music löschen"   on storage.objects;
create policy "music lesen" on storage.objects for select to authenticated
  using (bucket_id = 'music' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "music hochladen" on storage.objects for insert to authenticated
  with check (bucket_id = 'music' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "music ändern" on storage.objects for update to authenticated
  using (bucket_id = 'music' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "music löschen" on storage.objects for delete to authenticated
  using (bucket_id = 'music' and (storage.foldername(name))[1] = auth.uid()::text);

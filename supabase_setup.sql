-- VOID CORE v1.3 Supabase setup
-- Run in Supabase SQL Editor. Never expose service_role keys in the app.
create table if not exists public.player_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  save_data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.player_saves enable row level security;
drop policy if exists "Players read own save" on public.player_saves;
create policy "Players read own save" on public.player_saves
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Players insert own save" on public.player_saves;
create policy "Players insert own save" on public.player_saves
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Players update own save" on public.player_saves;
create policy "Players update own save" on public.player_saves
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);


-- v1.4 public profile + experimental leaderboard
create table if not exists public.player_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 2 and 18),
  updated_at timestamptz not null default now()
);
create unique index if not exists player_profiles_display_name_lower_idx
  on public.player_profiles (lower(display_name));

alter table public.player_profiles enable row level security;
drop policy if exists "Profiles visible to signed-in players" on public.player_profiles;
create policy "Profiles visible to signed-in players" on public.player_profiles
  for select to authenticated using (true);
drop policy if exists "Players manage own profile" on public.player_profiles;
create policy "Players manage own profile" on public.player_profiles
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

create table if not exists public.leaderboard_scores (
  user_id uuid primary key references auth.users(id) on delete cascade,
  lifetime_energy numeric not null default 0 check (lifetime_energy >= 0),
  singularities integer not null default 0 check (singularities >= 0),
  updated_at timestamptz not null default now()
);
alter table public.leaderboard_scores enable row level security;
drop policy if exists "Players read leaderboard" on public.leaderboard_scores;
create policy "Players read leaderboard" on public.leaderboard_scores
  for select to authenticated using (true);
drop policy if exists "Players submit own score" on public.leaderboard_scores;
create policy "Players submit own score" on public.leaderboard_scores
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Players update own score" on public.leaderboard_scores;
create policy "Players update own score" on public.leaderboard_scores
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

create or replace view public.leaderboard_public
with (security_invoker = true) as
select p.display_name, s.lifetime_energy, s.singularities
from public.leaderboard_scores s
join public.player_profiles p on p.user_id = s.user_id
order by s.lifetime_energy desc;
grant select on public.leaderboard_public to authenticated;

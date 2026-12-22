create table if not exists public.player_profiles (
    id uuid primary key references auth.users (id) on delete cascade,
    display_name text not null default '',
    settings jsonb not null default '{}'::jsonb,
    active_run jsonb,
    updated_at timestamptz not null default now()
);

alter table public.player_profiles enable row level security;

drop policy if exists "Players can read their own profile" on public.player_profiles;
create policy "Players can read their own profile"
    on public.player_profiles for select
    to authenticated
    using ((select auth.uid()) = id);

drop policy if exists "Players can create their own profile" on public.player_profiles;
create policy "Players can create their own profile"
    on public.player_profiles for insert
    to authenticated
    with check ((select auth.uid()) = id);

drop policy if exists "Players can update their own profile" on public.player_profiles;
create policy "Players can update their own profile"
    on public.player_profiles for update
    to authenticated
    using ((select auth.uid()) = id)
    with check ((select auth.uid()) = id);

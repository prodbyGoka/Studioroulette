-- Run this once in your Supabase project's SQL Editor.

-- One row per user, keyed to Supabase's built-in auth.users table.
create table if not exists public.profiles (
  id uuid references auth.users on delete cascade primary key,
  display_name text,
  instrument text,
  genre text,
  location text,
  bio text,
  avatar_url text,
  links jsonb not null default '[]'::jsonb,
  fame_rank integer not null default 0,
  loop_rank integer not null default 0,
  skill_rank integer not null default 0,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

-- Anyone can view profiles (this is what makes them public, linktree-style pages).
create policy "Profiles are viewable by everyone"
  on public.profiles for select
  using (true);

-- A user can only edit their own profile.
create policy "Users can update their own profile"
  on public.profiles for update
  using (auth.uid() = id);

create policy "Users can insert their own profile"
  on public.profiles for insert
  with check (auth.uid() = id);

-- Automatically create a profile row the moment someone signs up,
-- so profile.html always has a row to read/update.
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, split_part(new.email, '@', 1))
  on conflict (id) do nothing;
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

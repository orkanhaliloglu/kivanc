-- Add per-user sleep target (HH:MM) to profiles.
alter table public.profiles
  add column if not exists sleep_goal text not null default '21:30'
  check (sleep_goal ~ '^([01]\d|2[0-3]):[0-5]\d$');

create table if not exists public.ari_sessions (
  id uuid primary key,
  state jsonb not null default '{}'::jsonb,
  request_count integer not null default 0 check (request_count >= 0),
  window_started_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists ari_sessions_created_at_idx
  on public.ari_sessions (created_at desc);

alter table public.ari_sessions enable row level security;

-- No client-facing policies: only the Edge Function's server-side service role
-- may access this table. Never expose the service-role key in the website.
revoke all on public.ari_sessions from anon, authenticated;

create or replace function public.ari_sessions_set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists ari_sessions_updated_at on public.ari_sessions;
create trigger ari_sessions_updated_at
before update on public.ari_sessions
for each row execute function public.ari_sessions_set_updated_at();

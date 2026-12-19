create table if not exists public.nwa_code_rooms (
  id uuid primary key default gen_random_uuid(),
  code text not null unique check (code ~ '^[A-HJ-NP-Z2-9]{5}$'),
  host_token_hash text not null,
  players jsonb not null default '[]'::jsonb,
  words jsonb not null default '[]'::jsonb,
  key_map jsonb not null default '[]'::jsonb,
  revealed jsonb not null default '[]'::jsonb,
  status text not null default 'lobby' check (status in ('lobby','active','finished')),
  turn text check (turn in ('red','blue')),
  scores jsonb not null default '{"red":9,"blue":8}'::jsonb,
  clue jsonb,\n  guesses_used integer not null default 0 check (guesses_used >= 0 and guesses_used <= 10),\n  guess_limit integer not null default 0 check (guess_limit between 0 and 10),
  timer_seconds integer not null default 0 check (timer_seconds between 0 and 600),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  expires_at timestamptz not null default now() + interval '12 hours'
);
alter table public.nwa_code_rooms enable row level security;
revoke all on public.nwa_code_rooms from anon, authenticated;
create index if not exists nwa_code_rooms_expires_idx on public.nwa_code_rooms(expires_at);

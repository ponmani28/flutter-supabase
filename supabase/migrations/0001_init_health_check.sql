create table if not exists public.app_health_checks (
  id uuid primary key default gen_random_uuid(),
  status text not null,
  message text not null,
  created_at timestamptz not null default now()
);

insert into public.app_health_checks (status, message)
values ('ok', 'PROJ-101 health check initialized');

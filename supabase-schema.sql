-- CCL v0.3: histórico privado de informes.
-- Ejecutar una sola vez en Supabase > SQL Editor > New query.
create table if not exists public.ccl_reports (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null,
  body text not null,
  created_at timestamptz not null default now()
);

create index if not exists ccl_reports_user_created_idx
  on public.ccl_reports (user_id, created_at desc);

alter table public.ccl_reports enable row level security;

-- Cada usuario autenticado solo puede consultar, insertar o borrar sus propios informes.
drop policy if exists "Users read own CCL reports" on public.ccl_reports;
create policy "Users read own CCL reports"
  on public.ccl_reports for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users insert own CCL reports" on public.ccl_reports;
create policy "Users insert own CCL reports"
  on public.ccl_reports for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users delete own CCL reports" on public.ccl_reports;
create policy "Users delete own CCL reports"
  on public.ccl_reports for delete
  to authenticated
  using (auth.uid() = user_id);

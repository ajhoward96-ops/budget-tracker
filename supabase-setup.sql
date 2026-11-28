-- Run once in the Supabase SQL Editor.
-- One row per user per month. Row-level security means each signed-in person can only ever see their own rows.

create table if not exists public.budgets (
  user_id    uuid        not null references auth.users (id) on delete cascade,
  month_key  text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, month_key)
);

alter table public.budgets enable row level security;

create policy "Read own budgets"
  on public.budgets for select
  using ((select auth.uid()) = user_id);

create policy "Insert own budgets"
  on public.budgets for insert
  with check ((select auth.uid()) = user_id);

create policy "Update own budgets"
  on public.budgets for update
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Delete own budgets"
  on public.budgets for delete
  using ((select auth.uid()) = user_id);

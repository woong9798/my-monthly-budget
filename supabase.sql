-- MY MONTHLY BUDGET: Supabase SQL Editor에서 전체 실행
create table if not exists public.budget_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  month text not null check (month ~ '^[0-9]{4}-[0-9]{2}$'),
  account text not null,
  description text not null,
  amount numeric(14,0) not null default 0 check (amount >= 0),
  category text not null default 'fixed' check (category in ('fixed','living','investment')),
  include_in_total boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists budget_items_user_month_idx
  on public.budget_items(user_id, month);
alter table public.budget_items enable row level security;
drop policy if exists "Users can view own budget items" on public.budget_items;
drop policy if exists "Users can insert own budget items" on public.budget_items;
drop policy if exists "Users can update own budget items" on public.budget_items;
drop policy if exists "Users can delete own budget items" on public.budget_items;
create policy "Users can view own budget items" on public.budget_items
  for select to authenticated using (auth.uid() = user_id);
create policy "Users can insert own budget items" on public.budget_items
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Users can update own budget items" on public.budget_items
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users can delete own budget items" on public.budget_items
  for delete to authenticated using (auth.uid() = user_id);

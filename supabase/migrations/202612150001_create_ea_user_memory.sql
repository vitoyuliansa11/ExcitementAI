create table if not exists public.ea_user_memory (
  user_id uuid primary key references auth.users(id) on delete cascade,
  content text not null default '' check (char_length(content) <= 3000),
  updated_at timestamptz not null default now()
);
alter table public.ea_user_memory enable row level security;
drop policy if exists "Users can view own AI memory" on public.ea_user_memory;
create policy "Users can view own AI memory" on public.ea_user_memory for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own AI memory" on public.ea_user_memory;
create policy "Users can insert own AI memory" on public.ea_user_memory for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own AI memory" on public.ea_user_memory;
create policy "Users can update own AI memory" on public.ea_user_memory for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users can delete own AI memory" on public.ea_user_memory;
create policy "Users can delete own AI memory" on public.ea_user_memory for delete to authenticated using (auth.uid() = user_id);
grant select, insert, update, delete on public.ea_user_memory to authenticated;

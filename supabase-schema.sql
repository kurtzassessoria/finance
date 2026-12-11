-- Finance OS — execute no Supabase: SQL Editor > New query > Run
create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

create policy "dono le" on public.user_data
  for select using (auth.uid() = user_id);
create policy "dono insere" on public.user_data
  for insert with check (auth.uid() = user_id);
create policy "dono atualiza" on public.user_data
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "dono apaga" on public.user_data
  for delete using (auth.uid() = user_id);

-- Em Authentication > Providers > Email: mantenha "Email" ativo.
-- Para uso pessoal, desative "Allow new users to sign up" depois de criar sua conta.

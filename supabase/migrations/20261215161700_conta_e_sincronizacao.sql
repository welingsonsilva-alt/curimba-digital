-- Curimba Digital: conta opcional com favoritos e lista sincronizados
-- Cada pessoa so enxerga a propria biblioteca. Conta comum nasce como
-- "terreiro" e nunca vira admin sozinha.

begin;

create table if not exists public.biblioteca_usuario (
  user_id uuid primary key references auth.users (id) on delete cascade,
  favoritos text[] not null default '{}',
  lista_gira text[] not null default '{}',
  updated_at timestamptz not null default now()
);

alter table public.biblioteca_usuario enable row level security;

drop policy if exists "biblioteca_propria" on public.biblioteca_usuario;
create policy "biblioteca_propria"
  on public.biblioteca_usuario for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

revoke all on public.biblioteca_usuario from anon;
grant select, insert, update, delete on public.biblioteca_usuario to authenticated;

create or replace function public.criar_perfil_novo_usuario()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, email, nome_completo, tipo_acesso)
  values (
    new.id,
    new.email,
    coalesce(new.raw_user_meta_data ->> 'nome', ''),
    'terreiro'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists ao_criar_usuario on auth.users;
create trigger ao_criar_usuario
  after insert on auth.users
  for each row execute function public.criar_perfil_novo_usuario();

commit;

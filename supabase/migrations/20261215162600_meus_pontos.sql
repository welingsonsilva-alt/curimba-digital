-- Curimba Digital: indicar ponto exige login e vira "Meus pontos"
-- Sugestao ganha dono e status. Aprovada e recusada ficam registradas
-- para a pessoa acompanhar, em vez de sumirem da tabela.

begin;

alter table public.sugestoes_pontos
  add column if not exists user_id uuid references auth.users (id) on delete set null,
  add column if not exists status text not null default 'pendente',
  add column if not exists ponto_slug text;

alter table public.sugestoes_pontos
  drop constraint if exists sugestoes_pontos_status_check;
alter table public.sugestoes_pontos
  add constraint sugestoes_pontos_status_check
  check (status in ('pendente', 'aprovada', 'recusada'));

create index if not exists sugestoes_pontos_user_idx
  on public.sugestoes_pontos (user_id, criado_em desc);

-- Indicar agora exige conta: sai o insert publico, entra insert do dono.
drop policy if exists "sugestoes_pontos_insert_publico" on public.sugestoes_pontos;
drop policy if exists "sugestoes_pontos_insert_proprio" on public.sugestoes_pontos;
create policy "sugestoes_pontos_insert_proprio"
  on public.sugestoes_pontos for insert
  to authenticated
  with check (auth.uid() = user_id and status = 'pendente');

drop policy if exists "sugestoes_pontos_select_proprio" on public.sugestoes_pontos;
create policy "sugestoes_pontos_select_proprio"
  on public.sugestoes_pontos for select
  to authenticated
  using (auth.uid() = user_id);

revoke insert on public.sugestoes_pontos from anon;

commit;

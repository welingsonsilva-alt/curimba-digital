-- Curimba Digital: aviso quando a sugestao e aprovada ou recusada
-- A pessoa ve o aviso ao abrir o site e dispensa. So o admin muda status.

begin;

alter table public.sugestoes_pontos
  add column if not exists aviso_visto boolean not null default true;

drop policy if exists "sugestoes_pontos_update_proprio" on public.sugestoes_pontos;
create policy "sugestoes_pontos_update_proprio"
  on public.sugestoes_pontos for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create or replace function public.proteger_status_sugestao()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if not public.is_admin() then
    new.status := old.status;
    new.ponto_slug := old.ponto_slug;
    new.user_id := old.user_id;
  end if;
  return new;
end;
$$;

drop trigger if exists proteger_status_sugestao on public.sugestoes_pontos;
create trigger proteger_status_sugestao
  before update on public.sugestoes_pontos
  for each row execute function public.proteger_status_sugestao();

commit;

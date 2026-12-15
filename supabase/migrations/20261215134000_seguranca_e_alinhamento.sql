-- Curimba Digital: seguranca (RLS) + alinhamento schema/codigo
-- Baseado no levantamento somente leitura de 15/12/2026 no projeto
-- Supabase "pontos de umbanda".
--
-- O que esta migration faz:
-- 1. Garante as colunas que o site usa (a maioria ja existe) e o
--    padrao de aprovado para pontos novos.
-- 2. Liga RLS nas tabelas expostas e cria policies de permissao minima.
-- 3. Impede que um usuario comum se promova a admin pelo proprio perfil.
-- 4. Ajusta a funcao de contador de acessos para funcionar com RLS ligado.
--
-- O que ela NAO faz:
-- - Nao apaga nenhuma tabela ou coluna existente.
-- - Nao desliga o cadastro publico. Isso e uma configuracao do Auth
--   (Authentication > Sign In / Providers > Allow new users to sign up)
--   e deve ser desligado manualmente se somente o admin usa o painel.
--
-- Antes de aplicar: exportar/backup das tabelas e guardar as policies
-- atuais. Se existirem datas duplicadas em public.acessos, a criacao do
-- indice unico abaixo falha e a transacao inteira e revertida.

begin;

-- ---------------------------------------------------------------------
-- 1. Alinhamento de schema: colunas usadas pelo codigo
-- ---------------------------------------------------------------------

alter table public.pontos
  add column if not exists aprovado boolean not null default true,
  add column if not exists link_youtube text,
  add column if not exists link_spotify text;

alter table public.linhas_trabalho
  add column if not exists categoria text;

alter table public.sugestoes_pontos
  add column if not exists link_spotify text;

alter table public.sugestoes_extras
  add column if not exists mensagem text;

-- Pontos existentes sem marcacao sao tratados como aprovados, e
-- ponto novo nasce aprovado somente quando o admin cadastra.
alter table public.pontos
  alter column aprovado set default true;

update public.pontos
set aprovado = true
where aprovado is null;

create index if not exists pontos_aprovado_titulo_idx
  on public.pontos (aprovado, titulo);

create index if not exists sugestoes_pontos_criado_em_idx
  on public.sugestoes_pontos (criado_em desc);

create unique index if not exists acessos_data_uidx
  on public.acessos (data);

-- ---------------------------------------------------------------------
-- 2. Helper de admin
-- ---------------------------------------------------------------------
-- SECURITY DEFINER para consultar profiles sem depender das policies
-- da propria tabela profiles e sem risco de recursao de RLS.

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles
    where profiles.id = auth.uid()
      and profiles.tipo_acesso in ('master', 'admin')
  );
$$;

revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;

-- ---------------------------------------------------------------------
-- 3. Ligar RLS em todas as tabelas do app
-- ---------------------------------------------------------------------

alter table public.pontos enable row level security;
alter table public.profiles enable row level security;
alter table public.linhas_trabalho enable row level security;
alter table public.sugestoes_pontos enable row level security;
alter table public.sugestoes_extras enable row level security;
alter table public.acessos enable row level security;
alter table public.lojas enable row level security;
alter table public.terreiros enable row level security;
alter table public.sugestoes_locais enable row level security;

-- ---------------------------------------------------------------------
-- 4. Policies
-- ---------------------------------------------------------------------

-- pontos: leitura publica somente de aprovados; escrita somente admin.
drop policy if exists "Leitura pública de pontos aprovados" on public.pontos;
drop policy if exists "Permitir leitura pública de pontos" on public.pontos;
drop policy if exists "Pontos aprovados são públicos" on public.pontos;
drop policy if exists "Permitir leitura publica dos pontos" on public.pontos;
drop policy if exists "Permitir leitura pública" on public.pontos;
drop policy if exists "Permitir leitura pública de pontos aprovados" on public.pontos;
drop policy if exists "pontos_select_publico_aprovado" on public.pontos;
drop policy if exists "pontos_admin_tudo" on public.pontos;

create policy "pontos_select_publico_aprovado"
  on public.pontos
  for select
  to anon, authenticated
  using (aprovado = true or public.is_admin());

create policy "pontos_admin_tudo"
  on public.pontos
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- profiles: usuario le o proprio perfil. Sem policy de update, ninguem
-- altera o proprio tipo_acesso pela API. Quem e master e gerenciado
-- somente pelo painel do Supabase ou por SQL de servico.
drop policy if exists "Usuário pode ver seu próprio perfil" on public.profiles;
drop policy if exists "Usuário pode atualizar seu próprio perfil" on public.profiles;
drop policy if exists "Perfis são privados" on public.profiles;
drop policy if exists "profiles_select_proprio" on public.profiles;
drop policy if exists "profiles_admin_select" on public.profiles;

create policy "profiles_select_proprio"
  on public.profiles
  for select
  to authenticated
  using (auth.uid() = id);

create policy "profiles_admin_select"
  on public.profiles
  for select
  to authenticated
  using (public.is_admin());

-- linhas_trabalho: leitura publica; escrita somente admin.
drop policy if exists "linhas_select_publico" on public.linhas_trabalho;
drop policy if exists "linhas_admin_tudo" on public.linhas_trabalho;

create policy "linhas_select_publico"
  on public.linhas_trabalho
  for select
  to anon, authenticated
  using (true);

create policy "linhas_admin_tudo"
  on public.linhas_trabalho
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- sugestoes_pontos: publico somente insere; admin gerencia.
drop policy if exists "sugestoes_pontos_insert_publico" on public.sugestoes_pontos;
drop policy if exists "sugestoes_pontos_admin_tudo" on public.sugestoes_pontos;

create policy "sugestoes_pontos_insert_publico"
  on public.sugestoes_pontos
  for insert
  to anon, authenticated
  with check (true);

create policy "sugestoes_pontos_admin_tudo"
  on public.sugestoes_pontos
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- sugestoes_extras: publico somente insere; admin gerencia.
drop policy if exists "sugestoes_extras_insert_publico" on public.sugestoes_extras;
drop policy if exists "sugestoes_extras_admin_tudo" on public.sugestoes_extras;

create policy "sugestoes_extras_insert_publico"
  on public.sugestoes_extras
  for insert
  to anon, authenticated
  with check (true);

create policy "sugestoes_extras_admin_tudo"
  on public.sugestoes_extras
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- acessos: somente admin le. O incremento acontece pela funcao abaixo.
drop policy if exists "acessos_admin_select" on public.acessos;

create policy "acessos_admin_select"
  on public.acessos
  for select
  to authenticated
  using (public.is_admin());

-- lojas e terreiros: leitura publica; escrita somente admin.
-- Se outro app grava nessas tabelas como visitante, revisar antes.
drop policy if exists "lojas_select_publico" on public.lojas;
drop policy if exists "lojas_admin_tudo" on public.lojas;

create policy "lojas_select_publico"
  on public.lojas
  for select
  to anon, authenticated
  using (true);

create policy "lojas_admin_tudo"
  on public.lojas
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

drop policy if exists "terreiros_select_publico" on public.terreiros;
drop policy if exists "terreiros_admin_tudo" on public.terreiros;

create policy "terreiros_select_publico"
  on public.terreiros
  for select
  to anon, authenticated
  using (true);

create policy "terreiros_admin_tudo"
  on public.terreiros
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- sugestoes_locais: publico somente insere; admin gerencia.
drop policy if exists "sugestoes_locais_insert_publico" on public.sugestoes_locais;
drop policy if exists "sugestoes_locais_admin_tudo" on public.sugestoes_locais;

create policy "sugestoes_locais_insert_publico"
  on public.sugestoes_locais
  for insert
  to anon, authenticated
  with check (true);

create policy "sugestoes_locais_admin_tudo"
  on public.sugestoes_locais
  for all
  to authenticated
  using (public.is_admin())
  with check (public.is_admin());

-- ---------------------------------------------------------------------
-- 5. Grants minimos (RLS continua sendo a trava principal)
-- ---------------------------------------------------------------------

revoke all on public.pontos from anon, authenticated;
grant select on public.pontos to anon, authenticated;
grant insert, update, delete on public.pontos to authenticated;

revoke all on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;

revoke all on public.linhas_trabalho from anon, authenticated;
grant select on public.linhas_trabalho to anon, authenticated;
grant insert, update, delete on public.linhas_trabalho to authenticated;

revoke all on public.sugestoes_pontos from anon, authenticated;
grant insert on public.sugestoes_pontos to anon, authenticated;
grant select, update, delete on public.sugestoes_pontos to authenticated;

revoke all on public.sugestoes_extras from anon, authenticated;
grant insert on public.sugestoes_extras to anon, authenticated;
grant select, update, delete on public.sugestoes_extras to authenticated;

revoke all on public.acessos from anon, authenticated;
grant select on public.acessos to authenticated;

revoke all on public.lojas from anon, authenticated;
grant select on public.lojas to anon, authenticated;
grant insert, update, delete on public.lojas to authenticated;

revoke all on public.terreiros from anon, authenticated;
grant select on public.terreiros to anon, authenticated;
grant insert, update, delete on public.terreiros to authenticated;

revoke all on public.sugestoes_locais from anon, authenticated;
grant insert on public.sugestoes_locais to anon, authenticated;
grant select, update, delete on public.sugestoes_locais to authenticated;

-- ---------------------------------------------------------------------
-- 6. Contador de acessos funcionando com RLS ligado
-- ---------------------------------------------------------------------
-- SECURITY DEFINER porque visitante nao tem acesso direto a tabela.
-- A data aceita fica limitada a janela de um dia em torno de hoje em
-- America/Sao_Paulo, para nao permitir inflar datas arbitrarias.

create or replace function public.incrementar_acesso(dia_atual date)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  hoje date := (now() at time zone 'America/Sao_Paulo')::date;
  dia date := coalesce(dia_atual, hoje);
begin
  if dia < hoje - 1 or dia > hoje + 1 then
    dia := hoje;
  end if;

  insert into public.acessos (data, contador)
  values (dia, 1)
  on conflict (data)
  do update set contador = coalesce(public.acessos.contador, 0) + 1;
end;
$$;

revoke all on function public.incrementar_acesso(date) from public;
grant execute on function public.incrementar_acesso(date) to anon, authenticated;

commit;

-- Área de Conhecimento gerenciável pelo painel admin.
-- Aplicada no Supabase (projeto pontos de umbanda) em 2026-12-24;
-- este arquivo é o registro. Não reaplicar sem conferir o estado atual.
--
-- Apostilas, livros para venda (link de afiliado em link_url) e
-- informações novas ficam em public.conhecimento_itens.
-- PDF de apostila vai para o bucket público "apostilas" e o caminho
-- fica em arquivo_path. Leitura pública só do que está publicado;
-- admin (public.is_admin()) gerencia tudo.

create table if not exists public.conhecimento_itens (
  id uuid primary key default gen_random_uuid(),
  tipo text not null check (tipo in ('apostila', 'livro', 'informacao')),
  titulo text not null,
  autor text,
  descricao text,
  link_url text,
  arquivo_path text,
  secao text,
  ordem int not null default 0,
  publicado boolean not null default true,
  criado_em timestamptz not null default now()
);

alter table public.conhecimento_itens enable row level security;

drop policy if exists "conhecimento_leitura_publica" on public.conhecimento_itens;
create policy "conhecimento_leitura_publica" on public.conhecimento_itens
  for select using (publicado = true);

drop policy if exists "conhecimento_admin_tudo" on public.conhecimento_itens;
create policy "conhecimento_admin_tudo" on public.conhecimento_itens
  for all using (public.is_admin()) with check (public.is_admin());

-- Bucket público para os PDFs das apostilas (até 10 MB, só PDF).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('apostilas', 'apostilas', true, 10485760, array['application/pdf'])
on conflict (id) do nothing;

drop policy if exists "apostilas_leitura_publica" on storage.objects;
create policy "apostilas_leitura_publica" on storage.objects
  for select using (bucket_id = 'apostilas');

drop policy if exists "apostilas_admin_escreve" on storage.objects;
create policy "apostilas_admin_escreve" on storage.objects
  for all using (bucket_id = 'apostilas' and public.is_admin())
  with check (bucket_id = 'apostilas' and public.is_admin());

-- Livros indicados iniciais, ainda sem link de afiliado.
-- O Welingson cola o link de venda pelo painel, aba Conhecimento.
insert into public.conhecimento_itens (tipo, titulo, autor, descricao, ordem, publicado)
select 'livro',
  'ABC do Ogã: O Valor da Curimba na Umbanda',
  'Severino Sena · Editora Madras · 184 páginas',
  'Apresenta o universo do ogã, com os toques detalhados: posição das mãos e locais de toque no atabaque, com numeração ritmada. Traz pontos de defumação, batimento de cabeça, toalhas, pemba e visita, e pontos das linhas de orixás e entidades com explicação, saudações e sincretismos. Também classifica os pontos por categoria (chamada, subida, firmeza, coroa, demanda, agradecimento e saudação), para cantar o ponto certo no momento certo.',
  1, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'livro' and titulo = 'ABC do Ogã: O Valor da Curimba na Umbanda'
);

insert into public.conhecimento_itens (tipo, titulo, autor, descricao, ordem, publicado)
select 'livro',
  'O Livro Básico dos Ogãs',
  'Sandro da Costa Mattos · Ícone Editora · Edição de 2005',
  'Manual de formação do ogã a partir de 20 anos de experiência do autor, até chegar a alabê. Fala de música e religiosidade, da história dos tambores e do atabaque e dos instrumentos auxiliares. Passa pelos títulos e cargos do ogã, pelas denominações nas nações africanas, mediunidade, iniciação, comportamento e disciplina. Traz saudações, pontos cantados, toques e ritmos, além de cobertura, firmeza, cruzamento e energização dos atabaques, como alimentar, descarregar e trocar o couro, guias e colares, manutenção e montagem do instrumento, letras de pontos e o Hino da Umbanda.',
  2, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'livro' and titulo = 'O Livro Básico dos Ogãs'
);

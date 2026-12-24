-- Capa nos livros indicados (e imagem opcional em apostila/informação).
-- Aplicado em 2026-12-24 no projeto "pontos de umbanda".
-- A imagem fica no bucket público "apostilas", pasta capas/, e o endereço
-- público é gravado em imagem_url. Upload pelo painel admin, aba Conhecimento.
-- Policy temporária capas_upload_inicial (insert anon/authenticated em capas/%)
-- foi criada para o upload inicial das 7 capas e deve ser removida depois dele;
-- o upload do painel usa a policy apostilas_admin_escreve já existente.

alter table public.conhecimento_itens
  add column if not exists imagem_url text;

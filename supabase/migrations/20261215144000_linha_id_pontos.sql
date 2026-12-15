-- Curimba Digital: liga cada ponto a sua linha de trabalho
-- Mantem a coluna de texto "linha" por compatibilidade. O admin passa a
-- gravar linha_id, e renomear uma linha nao quebra mais o vinculo.

begin;

alter table public.pontos
  add column if not exists linha_id uuid
  references public.linhas_trabalho (id) on delete set null;

update public.pontos as pontos
set linha_id = linhas.id
from public.linhas_trabalho as linhas
where pontos.linha_id is null
  and lower(trim(pontos.linha)) = lower(trim(linhas.nome));

create index if not exists pontos_linha_id_idx
  on public.pontos (linha_id);

commit;

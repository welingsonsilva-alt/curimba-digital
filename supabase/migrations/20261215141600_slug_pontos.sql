-- Curimba Digital: slug para pagina propria de cada ponto
-- Gera enderecos como /ponto/ogum-beira-mar a partir do titulo.
-- Titulos repetidos recebem sufixo numerico. Nenhum dado e apagado.

begin;

alter table public.pontos
  add column if not exists slug text;

with base as (
  select
    id,
    trim(both '-' from regexp_replace(
      translate(
        lower(titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'
      ),
      '[^a-z0-9]+',
      '-',
      'g'
    )) as slug_base
  from public.pontos
  where slug is null or slug = ''
),
numerados as (
  select
    id,
    case when slug_base = '' then 'ponto' else slug_base end as slug_base,
    row_number() over (
      partition by case when slug_base = '' then 'ponto' else slug_base end
      order by id
    ) as numero
  from base
)
update public.pontos as pontos
set slug = case
  when numerados.numero = 1 then numerados.slug_base
  else numerados.slug_base || '-' || numerados.numero
end
from numerados
where pontos.id = numerados.id;

create unique index if not exists pontos_slug_uidx
  on public.pontos (slug);

alter table public.pontos
  alter column slug set not null;

commit;

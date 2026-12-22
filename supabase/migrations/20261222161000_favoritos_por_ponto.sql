-- Contagem de favoritos por ponto para o grafico do admin.
-- Devolve somente slug e total, sem expor quem favoritou.
create or replace function public.favoritos_por_ponto()
returns table (slug text, total bigint)
language sql
security definer
set search_path = public
as $$
  select f.slug, count(*)::bigint as total
  from public.biblioteca_usuario b
  cross join lateral unnest(coalesce(b.favoritos, '{}')) as f(slug)
  group by f.slug
  order by total desc, f.slug;
$$;
revoke all on function public.favoritos_por_ponto() from public;
revoke all on function public.favoritos_por_ponto() from anon;
grant execute on function public.favoritos_por_ponto() to authenticated;

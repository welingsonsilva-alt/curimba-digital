-- Quem esta logado pode preencher link que falta em ponto aprovado.
-- Nunca altera nem apaga link ja salvo: so grava onde esta vazio.
create or replace function public.preencher_link_ponto(p_slug text, p_tipo text, p_url text)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  afetados integer;
begin
  if auth.uid() is null then
    raise exception 'precisa estar logado';
  end if;

  if p_tipo = 'youtube' then
    if p_url !~ '^https://(www\.|m\.|music\.)?youtube\.com/' and p_url !~ '^https://youtu\.be/' then
      raise exception 'link de youtube invalido';
    end if;
    update public.pontos
       set link_youtube = p_url
     where slug = p_slug
       and aprovado = true
       and (link_youtube is null or btrim(link_youtube) = '');
  elsif p_tipo = 'spotify' then
    if p_url !~ '^https://open\.spotify\.com/([^/]+/)?track/' then
      raise exception 'link de spotify invalido';
    end if;
    update public.pontos
       set link_spotify = p_url
     where slug = p_slug
       and aprovado = true
       and (link_spotify is null or btrim(link_spotify) = '');
  else
    raise exception 'tipo invalido';
  end if;

  get diagnostics afetados = row_count;
  return afetados > 0;
end;
$$;

revoke all on function public.preencher_link_ponto(text, text, text) from public;
revoke all on function public.preencher_link_ponto(text, text, text) from anon;
grant execute on function public.preencher_link_ponto(text, text, text) to authenticated;

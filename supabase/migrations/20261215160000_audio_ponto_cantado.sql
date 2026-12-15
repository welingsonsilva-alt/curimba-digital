-- Curimba Digital: audio do ponto cantado enviado por visitante
-- Bucket publico para leitura (link impossivel de adivinhar, com UUID),
-- escrita so na pasta sugestoes/, limite de 10 MB e so formatos de audio.
-- O audio so aparece no site depois que o admin aprova a sugestao.

begin;

alter table public.sugestoes_pontos
  add column if not exists audio_path text;

alter table public.pontos
  add column if not exists audio_path text;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'audios-pontos',
  'audios-pontos',
  true,
  10485760,
  array['audio/webm', 'audio/mp4', 'audio/ogg', 'audio/mpeg', 'audio/x-m4a']
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "audios_sugestao_insert_publico" on storage.objects;
create policy "audios_sugestao_insert_publico"
  on storage.objects for insert
  to anon, authenticated
  with check (
    bucket_id = 'audios-pontos'
    and (storage.foldername(name))[1] = 'sugestoes'
  );

drop policy if exists "audios_admin_tudo" on storage.objects;
create policy "audios_admin_tudo"
  on storage.objects for all
  to authenticated
  using (bucket_id = 'audios-pontos' and public.is_admin())
  with check (bucket_id = 'audios-pontos' and public.is_admin());

commit;

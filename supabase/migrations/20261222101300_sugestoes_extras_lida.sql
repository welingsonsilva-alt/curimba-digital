-- Sugestões de melhoria viram histórico: check de verificada em vez de exclusão.
alter table public.sugestoes_extras add column if not exists lida boolean not null default false;

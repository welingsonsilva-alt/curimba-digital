# Supabase do Curimba Digital

Projeto identificado no levantamento de 15/12/2026: **pontos de umbanda**
(sa-east-1). Este repositório não guarda chaves, senhas nem connection
strings. As variáveis do site são `NEXT_PUBLIC_SUPABASE_URL` e
`NEXT_PUBLIC_SUPABASE_ANON_KEY`, configuradas na Vercel e no `.env.local`
de quem desenvolve.

## Migration pendente de aplicação

`migrations/20261215134000_seguranca_e_alinhamento.sql`

Ela foi preparada a partir de um levantamento somente leitura e ainda
precisa de revisão e aprovação antes de ser aplicada no banco de produção.

Resumo do que ela faz:

- Adiciona `aprovado`, `link_youtube` e `link_spotify` em `pontos`.
- Adiciona `categoria` em `linhas_trabalho`.
- Adiciona `link_spotify` em `sugestoes_pontos`.
- Adiciona `mensagem` em `sugestoes_extras` e libera `tipo` e `nome`
  para o formulário de melhoria do site.
- Liga RLS e cria policies de permissão mínima em `pontos`, `profiles`,
  `linhas_trabalho`, `sugestoes_pontos`, `sugestoes_extras`, `acessos`,
  `lojas`, `terreiros` e `sugestoes_locais`.
- Remove a possibilidade de um usuário alterar o próprio `role` em
  `profiles` pela API, fechando a autopromoção a admin.
- Ajusta `incrementar_acesso` para funcionar com RLS ligado.

Ela não apaga tabelas nem colunas.

## Antes de aplicar

1. Fazer backup ou exportação das tabelas.
2. Guardar as policies atuais:

```sql
select schemaname, tablename, policyname, roles, cmd, qual, with_check
from pg_policies
where schemaname = 'public'
order by tablename, cmd, policyname;
```

3. Confirmar que não existem datas duplicadas em `acessos`:

```sql
select data, count(*)
from public.acessos
group by data
having count(*) > 1;
```

4. Confirmar quem é admin:

```sql
select id, role
from public.profiles
where role = 'admin';
```

5. Confirmar se `lojas`, `terreiros` e `sugestoes_locais` são usados por
   outro app que grave como visitante. A migration assume leitura pública
   para lojas e terreiros, inserção pública para sugestões de locais e
   escrita somente para admin.

## Passo manual no Auth

Se somente o admin usa o painel, desligar o cadastro público em
**Authentication > Sign In / Providers > Allow new users to sign up**.
Isso não é feito pela migration.

## Depois de aplicar, conferir

```sql
-- RLS ligado nas tabelas do app
select relname, relrowsecurity
from pg_class
where relnamespace = 'public'::regnamespace
  and relkind = 'r'
order by relname;

-- Policies resultantes
select tablename, policyname, roles, cmd
from pg_policies
where schemaname = 'public'
order by tablename, cmd, policyname;
```

Testes manuais mínimos:

- Visitante sem login vê pontos aprovados e linhas.
- Visitante envia sugestão de ponto e sugestão de melhoria.
- Visitante não lê sugestões nem altera pontos pela API.
- Admin entra, aprova sugestão, edita ponto e gerencia linhas.
- Dashboard mostra as visitas do dia depois de abrir a home.

# Curimba Digital

Biblioteca de pontos de Umbanda para consultar, compartilhar e usar na gira,
mesmo sem internet depois da primeira visita.

Produção: https://curimba-digital.vercel.app

## O que tem

- Busca por título, linha e trecho da letra, ignorando acento.
- Página própria para cada ponto em `/ponto/[slug]`, com copiar letra e compartilhar.
- Favoritos e lista da gira na ordem do trabalho, salvos no aparelho.
- Modo gira em `/gira`: letra grande ajustável, anterior/próximo e tela acesa.
- Biblioteca offline: a última cópia carregada fica salva no aparelho.
- Sugestão de ponto e de melhoria pelo site, com aprovação no painel admin.
- Painel admin para pontos, linhas de trabalho, sugestões e acessos do dia.

## Stack

- Next.js, React, TypeScript e Tailwind CSS.
- Supabase para banco e login do admin, com RLS em todas as tabelas.
- Vercel para produção e previews.

## Rodando local

```bash
npm install
cp .env.example .env.local
npm run dev
```

Preencha `.env.local` com a URL e a chave pública do projeto Supabase
"pontos de umbanda". Nunca coloque chave secreta no front.

## Banco de dados

As migrations ficam em `supabase/migrations`, na ordem do nome do arquivo.
Antes de aplicar uma migration nova, confira o estado real das tabelas e
policies. O passo a passo e os cuidados estão em `supabase/README.md`.

Regras de acesso resumidas:

- Visitante lê pontos aprovados, linhas, lojas e terreiros.
- Visitante envia sugestões.
- Só o admin, com `profiles.tipo_acesso` em `master` ou `admin`, escreve nas
  tabelas oficiais.
- Cadastro público fica desligado. Conta nova só pelo painel do Supabase.

## Testes e build

```bash
npm test
npm run build
```

## Fluxo de mudança

1. Branch própria para cada entrega.
2. Pull request em rascunho e teste no preview da Vercel.
3. Merge só depois do teste aprovado.
4. Migration de banco aplicada com conferência antes e depois.

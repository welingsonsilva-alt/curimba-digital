-- Textos editáveis da Área de Conhecimento: fundamentos, toques e glossário.
-- Seed dos textos que estavam fixos em lib/conhecimento.ts, para o Welingson
-- editar no painel admin, aba Conhecimento, filtro Informação.
-- A página usa estes itens quando existem; sem eles, usa os textos estáticos de reserva.

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'O que é a curimba', 'A curimba é o conjunto de cantos, toques e ritmos que sustenta o trabalho espiritual na gira. É pelo ponto cantado e pelo toque do atabaque que a casa chama, saúda, firma e agradece às forças que estão trabalhando.

Cada ponto tem o seu momento: abrir, defumar, chamar uma linha, firmar, subir e encerrar. Cantar o ponto certo, na hora certa, ajuda a gira a correr com ordem, respeito e axé. Por isso a curimba se estuda com calma e se aprende também ouvindo quem já tem estrada.', 'Fundamentos', 1, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'O que é a curimba' and secao = 'Fundamentos'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'O papel do ogã', 'O ogã é quem cuida da curimba: toca o atabaque, puxa e sustenta os pontos e ajuda a manter o ritmo e a energia do trabalho do começo ao fim.

Mais do que tocar bem, o ogã precisa de disciplina, atenção e respeito pelo fundamento da casa. Ele observa a gira, percebe o momento de cada ponto e trabalha junto com a direção espiritual, sem chamar atenção para si. É um cargo de confiança e de serviço.', 'Fundamentos', 2, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'O papel do ogã' and secao = 'Fundamentos'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'O atabaque', 'O atabaque é o instrumento principal da curimba. O som do couro, tocado com as mãos, marca o ritmo dos pontos e ajuda a firmar a energia da gira.

Como instrumento sagrado, ele pede cuidado: limpeza, cobertura quando não está em uso, atenção ao couro e ao afinamento, sempre conforme o fundamento de cada casa. Tratar o atabaque com respeito faz parte do aprendizado de quem toca.', 'Fundamentos', 3, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'O atabaque' and secao = 'Fundamentos'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Defumação, abertura e fechamento', 'A gira costuma começar com a defumação, que limpa e prepara o ambiente e as pessoas para o trabalho. Depois vêm os pontos de abertura e de saudação, que chamam e reverenciam as forças da casa.

No fim, os pontos de encerramento agradecem, firmam o que foi feito e fecham o trabalho com respeito. A ordem e os pontos de cada momento variam conforme o fundamento de cada terreiro, e é esse fundamento que deve ser seguido.', 'Fundamentos', 4, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Defumação, abertura e fechamento' and secao = 'Fundamentos'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Ijexá', 'Toque cadenciado e balançado, muito conhecido nas giras. Costuma acompanhar pontos de linhas mais serenas e pede a mão firme sem acelerar.', 'Toques', 1, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Ijexá' and secao = 'Toques'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Congo', 'Toque marcado e dançante, bastante usado nos pontos de trabalho. O desenho das mãos se repete e sustenta o canto da casa inteira.', 'Toques', 2, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Congo' and secao = 'Toques'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Barravento', 'Toque mais rápido e movimentado, que levanta a energia da gira. Pede atenção para não atropelar o ponto cantado.', 'Toques', 3, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Barravento' and secao = 'Toques'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Cabula', 'Toque tradicional, de andamento firme, presente em muitas casas. Como os outros, o jeito de tocar muda conforme o fundamento.', 'Toques', 4, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Cabula' and secao = 'Toques'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Nagô', 'Toque de raiz africana, com desenho próprio das mãos no couro. É um dos ritmos clássicos que o ogã estuda na formação.', 'Toques', 5, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Nagô' and secao = 'Toques'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Gira', 'O trabalho espiritual da casa, com cantos, toques e atendimento.', 'Glossário', 1, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Gira' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Congá', 'O altar do terreiro, onde ficam as imagens e os elementos sagrados.', 'Glossário', 2, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Congá' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Pemba', 'Giz sagrado usado para riscar pontos e firmar trabalhos.', 'Glossário', 3, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Pemba' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Assentamento', 'Elementos firmados de uma força ou entidade, conforme o fundamento da casa.', 'Glossário', 4, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Assentamento' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Firmeza', 'Ponto ou ato que fortalece e sustenta a energia do trabalho.', 'Glossário', 5, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Firmeza' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Demanda', 'Trabalho ou ponto voltado a desfazer cargas e demandas espirituais.', 'Glossário', 6, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Demanda' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Subida', 'Ponto que encerra a presença da entidade e agradece pelo trabalho.', 'Glossário', 7, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Subida' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Chamada', 'Ponto que chama uma linha ou entidade para o trabalho.', 'Glossário', 8, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Chamada' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Curimba', 'Os cantos, toques e ritmos que sustentam a gira.', 'Glossário', 9, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Curimba' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Ogã', 'Quem cuida da curimba: toca, canta e sustenta o ritmo da gira.', 'Glossário', 10, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Ogã' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Alabê', 'Ogã mais experiente, que comanda os toques e a curimba da casa.', 'Glossário', 11, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Alabê' and secao = 'Glossário'
);

insert into public.conhecimento_itens (tipo, titulo, descricao, secao, ordem, publicado)
select 'informacao', 'Ponto riscado', 'Desenho feito com pemba que representa a força ou entidade.', 'Glossário', 12, true
where not exists (
  select 1 from public.conhecimento_itens
  where tipo = 'informacao' and titulo = 'Ponto riscado' and secao = 'Glossário'
);

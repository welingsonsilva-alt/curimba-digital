-- Transcrição Abertura das apostilas (Curimba Digital)
-- 15 pontos de Abertura clara em public.pontos (aprovado=true) e 80 duvidosos em public.sugestoes_pontos (pendente, conferir linha).
-- Gerado por script a partir de transcricao-abertura.md. Não aplicado no banco.

with dados(titulo, linha, letra, slug) as (
  values
  ('Abertura da Gira', 'Abertura', 'Vamos abrir a nossa gira com fé (Eu vou)
Vamos luzir a gira com dedicação
Pedindo a Deus e a todo Santo
A luz do manto da proteção
Gira, gira, gira dos Caboclos
Sem sua gira eu não posso trabalhar
Eu vou chamar as Sete Linhas da Umbanda
Sempre com a força de Ogum – Ogunhê!
E receber o bem que vem da Aruanda
Para todos e pra qualquer um', 'abertura-da-gira'),
  ('Abrindo a nossa gira', 'Abertura', 'Abrindo a nossa gira
Pedindo a proteção
Do nosso pai Oxalá
Oh Umbanda!
Pra cumprir nossa missão
Do nosso pai Oxalá
Oh Umbanda!
Pra cumprir nossa missão', 'abrindo-a-nossa-gira'),
  ('Anjo da Guarda', 'Abertura', 'Lá no céu uma luz brilhou
Anjos no terreiro eu chamei
Oh Deus, Oh Deus
Como brilha bonito
O anjo que está em mim
Como brilha bonito
O anjo que está em mim
Se Oxalá permitir
Que venha meu anjo
Me guarde meu anjo
Me abençoe meu anjo
Meu anjo da guarda
Me guarde meu anjo
Me abençoe meu anjo
Meu anjo de luz', 'anjo-da-guarda'),
  ('Bate cabeça', 'Abertura', 'Bate a cabeça filhos de Umbanda
Bate a cabeça filhos de fé
Pra você que é filho de Pemba
Pra você que é filho de fé
Vamos bate essa cabeça
E peça a Zambi o que quiser', 'bate-cabeca'),
  ('Engoma de Ogan Kaian', 'Abertura', 'Nossa Engoma é a alma musical
Seu Ogan Kaian é seu chefe principal
Comandando os ogans que aqui estão
Dando seu suor com humildade e devoção (2x)
Ogan Kaian chamou pra saravar
Vem seu Zé Pilintra pra curimba alegrar
Vibrando com os nossos ogans
Trazendo ao terreiro a força na percussão
Vibra Lé, Vibra Rumpi, Vibra Rum,
E vibra toda a Percussão,
Vibra samba, Vibra a Umbanda
Na palma da minha mão (2x)', 'engoma-de-ogan-kaian'),
  ('Engoma do Seu Ogan Kaian', 'Abertura', 'Salve a Engoma do Terreiro
Salve Sambas e Ogans
Que vem firmar sua fé
Com as bênçãos de Sêo Ogan Kaian
No Congá de Akuan (2x)
Nossa Engoma é a alma musical
Seu Ogan Kaian é seu chefe principal
Comandando os ogans que aqui estão
Dando seu suor com humildade e devoção
Vibra Lé
Vibra Rumpi
Vibra Rum
E vibra toda a percussão
Vibra a Samba
Vibra a Umbanda
Na palma da minha mão (2x)', 'engoma-do-seu-ogan-kaian'),
  ('Eu abro a nossa gira', 'Abertura', 'Eu abro a nossa gira
Com Deus e Nossa Senhora
Eu abro a nossa gira
Samborê pemba de Angola
Eu abro a nossa gira
Com Deus e Nossa Senhora
Eu abro a nossa gira
Samborê pemba de Angola
Eu vou pedir a Deus
E aos anjos lá do céu
Eu vou pedir a Deus
E aos anjos lá do céu
Me abram essa Umbanda,
Glorioso São Miguel.
Me abram essa Umbanda,
Glorioso São Miguel.', 'eu-abro-a-nossa-gira'),
  ('Hino aos 9 Orixás', 'Abertura', 'Penso no dia que logo vai nascer
E o meu peito se enche de emoção
A esperança invade o meu ser
Eu sou feliz e gosto de viver
Pela beleza dos raios da manhã
Eu te saúdo Mamãe Iansã
Pela grandeza das ondas do mar
Me abençoe Mamãe Iemanjá
A mata virgem tem seu semeador
Ele é Oxóssi, Okê Okê Arô!
Na cachoeira eu vou me refazer
Nas águas claras de Oxum, Ai-iê-iê!
Se a injustiça faz guerra de poder
Valha-me a espada de Ogum, Ogunhê!
Não há doença que venha me vencer
Sou protegida de Obaluaê!
Eu sou da Paz
Mas sou um lutador
A minha lei quem dita é Xangô!
A alegria já tem inspiração
Na inocência de Cosme e Damião!
Não tenho medo, vou ter medo de quê?
Tenho ao meu lado, Nanã Buruquê!
E essa luz que vem de Oxalá!
Tenho a certeza vai me iluminar', 'hino-aos-9-orixas'),
  ('O Sabiá', 'Abertura', 'O sabiá canta alegre na Palmeira
E Xangô lá na pedreira
Os seus filhos vem salvar
Meu pai Ogum empunhando
A sua espada, manda um toque de
Alvorada, toda linha vai chegar (2x)', 'o-sabia'),
  ('O Sabiá', 'Abertura', 'A mais de 100 anos nascia
Uma nova energia de paz e de luz (2x)
Era a umbanda sagrada
Seu 7 encruzilhadas veio ensinar,
Era a umbanda sagrada
Uma força iluminada
Pelos sete Orixás,
Ensinou aqueles que sofrem
A buscar a luz de Pai Oxalá
Pedindo sempre o auxílio
Aos braços ternos de Mãe Iemanjá
Nos ensinou a caminhar
Pelas estradas de Pai Ogum
Nos trouxe amor e esperança
Nas vibrações de Mamãe Oxum
Era a umbanda sagrada Seu 7
Encruzilhadas veio ensinar
Era a umbanda sagrada
Uma força iluminada pelos 7 orixás
A flecha de Pai Oxóssi
Ela é certeira e vai nos guiar
O trono de Pai Xangô
Sua justiça não falhará
E minha Mãe Iansã guerreira
No barra vento o mal levar
E se a tristeza tocar seu coração
Chama os eres da umbanda
pra brincar (2x)', 'o-sabia-2'),
  ('Pedimos licença a Zambi', 'Abertura', 'Pedimos licença a Zambi
A Oxum e Iemanjá
Para abrir nossos trabalhos
Com a bandeira de Oxalá
Pedimos licença a Zambi
A Oxum e Iemanjá
Para abrir nossos trabalhos
Com a bandeira de Oxalá
Saravá Ogum, saravá congá
Saravá Ogum saravá congá
Saravá, Pai Omolu
Ele é rei, é orixá
Saravá as almas
Saravá congá
Saravá as almas
Saravá congá', 'pedimos-licenca-a-zambi'),
  ('Prece de Caritas', 'Abertura', 'Deus nosso Pai, que sois todo poder e bondade, daí forças aqueles que passam pela provação, daí luz aqueles que procuram a verdade, ponde no coração do homem a compaixão e a caridade.
Deus! Daí ao viajor a estrela guia, ao aflito a consolação, ao doente o repouso.
Pai! Daí ao culpado o arrependimento, ao espírito a verdade, a criança o guia, ao órfão o pai.
Senhor! Que a vossa bondade se estenda sobre tudo que criastes. Piedade, senhor para aqueles que não vos conhecem, esperança para aqueles que sofrem.
Que a vossa bondade permita aos espíritos consoladores, derramarem por toda a parte a paz, a esperança e a fé!
Deus! Um raio, uma faísca do vosso amor pode abrasar a terra; deixai-nos beber nas fontes águas! Dessa bondade fecunda e infinita e todas as lágrimas secarão, todas as dores se acalmarão. Um só coração, um só pensamento, subirá até vós como um grito de reconhecimento e de amor.
Como Moisés sobre a montanha, nós vos esperamos com os braços abertos. Oh, bondade, oh beleza, oh perfeição! e, queremos de alguma sorte merecer a vossa misericórdia.
Deus! Dai-nos a força de ajudarmos o progresso, a fim de subirmos até vós. Dai-nos a caridade pura, dai-nos a fé e a razão.
Dai-nos a simplicidade que fará de nossas almas o espelho onde se deve refletira a vossa santa e bendita imagem.
Em nome do pai do filho e do espírito santo, em de são Miguel Arcanjo rei chefe da Umbanda.', 'prece-de-caritas'),
  ('Saudação à Pemba', 'Abertura', 'Deus salve a Pemba
Também salve a toalha (2x)
Salve a coroa,
É de nosso Zambi, é o maior (2x)', 'saudacao-a-pemba'),
  ('Saudação às Sete Linhas', 'Abertura', 'Quando os caboclos trazem
As folhas da jurema
(OKÊ CABOCLO)
E os Pretos Velhos trazem
Arruda e guiné
(BABA É)
Eles vêm trabalhar na
lei de Umbanda,
Tem licença de Aruanda
Pra salvar a quem tem fé (2x)', 'saudacao-as-sete-linhas'),
  ('Asas de Aruanda', 'Abertura', 'Eu saúdo os Orixás e a força dos elementais
Para ter asas tem que ter o pé no chão (2x)
Saravá Umbanda, Salve Oxalá
Nas Asas de Aruanda meu vôo vou levantar
Saravá Umbanda, Salve Oxalá
Nas Asas de Aruanda eu aprendo a caminhar
Com a benção dos pretos velhos
Humildade e oração
Na flechada dos caboclos
Vou firmar dedicação
A alegria dos erês
Preenche meu coração
Para ter asas tem que ter o pé no chão (2x)
Saravá Umbanda, Salve Oxalá
Nas Asas de Aruanda meu voo vou levantar
Saravá Umbanda, Salve Oxalá
Nas Asas de Aruanda
Eu aprendo a caminhar (2x)', 'asas-de-aruanda')
),
normalizados as (
  select d.*,
    regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') as titulo_norm
  from dados d
)
insert into public.pontos
  (titulo, linha, letra, aprovado, slug, link_youtube, link_spotify)
select
  n.titulo,
  n.linha,
  n.letra,
  true,
  n.slug,
  null,
  null
from normalizados n
where not exists (
  select 1
  from public.pontos p
  where p.aprovado = true
    and regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
);

with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('A coroa de Pai Jacó', 'Pretos Velhos', 'A coroa de Pai Jacó
Rodiada de cipó
Pai Jacó vem na frente
Mais atrás vem a vovó
Vem Pai Jacó
Vem com alegria
Trazendo fluidos santos
Enviados por Maria
Vem Pai Jacó
Vem com alegria
Trazendo fluidos santos
Enviados por Maria'),
  ('A fazenda do lajeado', 'Pretos Velhos', 'A fazenda do lajeado
Tem quatro campos quadrados
A fazenda do lajeado
Tem quatro cantos quadrados
Cada campo tem um nego
Capinando seu roçado
Cada campo tem um nego
Capinando seu roçado
Deixa nego trabalhar
Oh, meu senhor, deixa nego trabalhar'),
  ('A lua quando nasce', 'Oxóssi', 'A lua quando nasce
Por traz daquela serra
Clareia uma choupana
Aonde Oxóssi mora
Já clareou, já clareou
Uma choupana aonde Oxóssi mora
Já clareou, já clareou
Uma choupana aonde Oxóssi mora'),
  ('As almas já acenderam o candeeiro', 'Pretos Velhos', 'As almas já acenderam o candeeiro
Ei, ei, lá no fundo do mar
As almas já acenderam o candeeiro
Ei, ei, lá no fundo do mar'),
  ('Atraca, atraca', 'Outros', 'Atraca, atraca
Quem vem na onda é Nanã
Atraca, atraca
Quem vem na onda é Nanã
É mamãe Oxum e mamãe Iemanjá
E mamãe sereia
Com sua ordenança
Ogum Beira-Mar'),
  ('Beira, beira e na beira do mar', 'Pretos Velhos', 'Beira, beira e na beira do mar
Os filhos de Maria Conga
Não pode balancear
Beira, beira e na beira do mar
Os filhos de Maria Conga
Não pode balancear'),
  ('Caboclo da Pantera', 'Caboclos', 'Ninguém domina o bicho
Ninguém domina a fera
Porque ninguém pode
Com o Caboclo da Pantera
Caboclo não veio
Nem com o risco do trovão
Mas chamou Seo Akuan
Que é o seu guardião'),
  ('Cambinda, firma seu ponto na porteira do curral', 'Pretos Velhos', 'Cambinda, firma seu ponto na porteira do curral
Cambinda, firma seu ponto na porteira do curral
Onde tem inimigos Cambinda não dorme
Acorda para vigiar
Onde tem inimigos Cambinda não dorme
Acorda para vigiar'),
  ('Candeeiro meu, aonde nasceu Jesus', 'Outros', 'Candeeiro meu, aonde nasceu Jesus
Candeeiro meu, aonde nasceu Jesus
Guiai-me, oh Virgem Imaculada
Mãe da divina luz
Guiai-me, oh Virgem Imaculada
Mãe da divina luz'),
  ('Casa de pedra', 'Pretos Velhos', 'Casa de pedra
Não foi feita para quebrar
Feiticeiro preto velho
Vem descer no meu congá
Casa de pedra
Não foi feita para quebrar
Feiticeiro preto velho
Vem descer no meu congá
Ele é preto quimbandeiro
Sua banda saravá
Vem chegando preto velho
Para descer no meu congá
Vem trazendo reza brava
Dentro do seu patuá
Ele é preto feiticeiro
Sua banda saravá
Saravá seu preto
E aos seus filhos no congá
Vem riscando o seu ponto
Para quimbanda começar'),
  ('Cascavel é cobra braba', 'Pretos Velhos', 'Cascavel é cobra braba
Urutu quem dá o bote
Cascavel é cobra braba
Urutu quem dá o bote
Chamei vô Manezinho pra vencer demanda forte
Chamei vô Manezinho pra vencer demanda forte'),
  ('Cativeiro, cativeiro', 'Pretos Velhos', 'Cativeiro, cativeiro
Cativeiro, cativeiro
Cativera
Aue meu cativeiro
Meu cativeiro
Cativera'),
  ('Choramingando as minhas mágoas', 'Ogum', 'Choramingando as minhas mágoas
Não vou a lugar nenhum
Antes eu gritasse, antes eu berrasse
Chamando por Ogum
Ogum, Ogum'),
  ('Choro meu cativeiro', 'Pretos Velhos', 'Choro meu cativeiro
Meu cativeiro, meu cativerá
Choro meu cativeiro
Meu cativeiro, meu cativerá
No tempo da escravidão
Preto velho muito trabalhou
Preto velho de tão judiado
Foi abençoado por Nosso Senhor
E quando chegava a noitinha
Preto velho agarrava o tambor
E ele ia para sua senzala
Saravá, pai Ogum! Saravá, pai Xangô!'),
  ('Corrente do Seo Akuan', 'Ogum', 'Pai Akuan guerreiro de Ogum (2x)
Essa corrente é de ferro é de aço
Com alma e coração (2x)
Elos batem no compasso da fé
Elos batem no compasso do amor
Não há demanda ou despacho
Sobre a luz da sua proteção (2x)'),
  ('E balança a gira', 'Pretos Velhos', 'E balança a gira
Eu quero ver tremer
Quem zomba de Maria Preta
Nesse terreiro, eu quero ver
E balança a gira
Eu quero ver tremer
Quem zomba de Maria Preta
Nesse terreiro, eu quero ver
Maria Preta fuma cachimbo
Maria Preta bebe marafa
Maria Preta cura feitiço
Maria Preta das sete encruzilhadas'),
  ('Ela é mamãe sereia', 'Iemanjá', 'Ela é mamãe sereia
Ela é mamãe Iemanjá
Ela vem das suas águas
Abençoar nosso congá
Ela vem das suas águas
Abençoar nosso congá'),
  ('Ela é uma moça bonita', 'Iansã', 'Ela é uma moça bonita
Ela é a dona do seu jacutá
O eparrei, eparrei Iansã
Ela vem de Aruanda
Segura o terreiro que eu quero ver
Ela vem de Aruanda
Segura o terreiro que eu quero ver'),
  ('Elas vivem no meio das flores', 'Pretos Velhos', 'Elas vivem no meio das flores
Olhando o céu, olhando o mar
Elas vivem no meio das flores
Olhando o céu, olhando o mar
Saravá, pretas velhas de Umbanda
Que vêm de Arauanda
Vêm pra trabalhar
Saravá, pretas velhas de Umbanda
Que vêm de Arauanda
Vêm pra trabalhar'),
  ('Eles vêm beirando o rio', 'Pretos Velhos', 'Eles vêm beirando o rio
Eles vêm beirando o mar
Eles vêm beirando o rio
Eles vêm beirando o mar
Saravá, pretos velhos de Aruanda
Que chegam para trabalhar
Saravá, pretos velhos de Aruanda
Que chegam para trabalhar'),
  ('Está caindo flor, ê caindo flor', 'Pretos Velhos', 'Está caindo flor, ê caindo flor
Está caindo flor, ê caindo flor
Lá do céu, cá na terra
Ou lelé caindo flor'),
  ('Eu caminhava', 'Xangô', 'Eu caminhava
Por uma linda cachoeira
Quando olhei para cima
Vi Xangô lá na pedreira
Eu caminhava
Por uma linda cachoeira
Quando olhei para cima
Vi Xangô lá na pedreira
Vim sarava, meu pai Xangô
Vim sarava, meu pai Xangô
Pedir Maleme, pedir Maleme'),
  ('Eu pisei na pedra', 'Pretos Velhos', 'Eu pisei na pedra
A pedra balanceou
Eu pisei na pedra
A pedra balanceou
O mundo estava torto
Santo Antônio endireitou
O mundo estava torto
Santo Antônio endireitou'),
  ('Eu sou filho de Iemanjá', 'Iemanjá', 'Eu sou filho de Iemanjá
Iemanjá é minha mãe
Ela é rainha do tesouro
Saravá no fundo mar
Oi saravá, no fundo do mar
Saravá, no fundo do mar'),
  ('Eô, eô, chegou Ogum com seu Mario', 'Ogum', 'Eô, eô, chegou Ogum com seu Mario
Eô, eô, é de demanda,
Ogum de Ronda chegou
Eô, eô, chegou, Ogum com seu Mario
Eô, eô, é de demanda,
Ogum de Ronda chegou
É de demanda, (4x)'),
  ('Firmeza da Tronqueira', 'Exu', 'Exu, Exu Tranca Ruas
Ele abre o terreiro
Ele fecha a rua (2x)
Portão de ferro
Cadeado de madeira (2x)
Quem é que abre a gira
é Tata Caveira (2x)'),
  ('Fé na banda, fé na banda', 'Pretos Velhos', 'Fé na banda, fé na banda
Fé na banda, só entra na banda quem tem fé
Fé na banda, fé na banda quem tem fé
Saravá, Maria Conga. Saravá, o Pai Tomé
Vou salvar vovó Rosa, bata palma quem tem fé
Fé na banda, fé na banda
Fé na banda, só entra na banda quem tem fé'),
  ('Lá no rio azul', 'Outros', 'Lá no rio azul
Eu avistei uma cobra-coral
Olê olé, oh meu pai Oxalá
Olê olé, oh meu pai Oxalá
Tambor, tambor
Vá buscar quem mora longe
Tambor, tambor
Vá buscar quem mora longe
Oxóssi é rei lá nas matas
Ogum, no Humaitá
Xangô é rei nas pedreiras
Mãe Sereia é rainha do mar'),
  ('Magia de Ogum Naruê', 'Ogum', 'Magia, magia que faz o meu corpo tremer
Magia, magia que chega em silêncio
Sem a gente ver
É o Senhor Ogum
É o rei da magia que vem nos socorrer
É o Senhor Ogum
Quem vence a magia é Ogum Naruê
Ogunhê'),
  ('Maria Conga, o que é que você quer', 'Pretos Velhos', 'Maria Conga, o que é que você quer
Maria Conga, o que é que você quer
Quero pemba, quero guia, quero figa de guiné
Quero pemba, quero guia, quero figa de guiné
Maria Conga, cadê pai Mané
Está no mato apanhando guiné
Maria Conga cadê pai Mané
Está no mato apanhando guiné
Peça a ele que quando vier
Que suba a escada não bata com o pé
Peça a ele que quando vier
Que suba a escada não bata com o pé'),
  ('Me abra essa gira, Ogum', 'Ogum', 'Me abra essa gira, Ogum
Não deixa a demanda entrar
Me abra essa gira, Ogum
Não deixa a demanda entrar
É hora, é hora é hora, Ogum
É hora de trabalhar
É hora, é hora, é hora, Ogum
É hora de trabalhar'),
  ('Meu cachimbo está no toco', 'Pretos Velhos', 'Meu cachimbo está no toco
Mandei moleque ir buscar
Meu cachimbo está no toco
Mandei moleque ir buscar
Moleque ficou brincando
Meu cachimbo ficou lá
Moleque ficou brincando
Meu cachimbo ficou lá
Negro estava sonhando, só desejando ô... Angola
Negro estava sonhando, só desejando ô... Angola
Só sonhando... tão longe, Angola'),
  ('Meu cachimbo tem mironga', 'Pretos Velhos', 'Meu cachimbo tem mironga
Meu cachimbo tem saber
Meu cachimbo tem mironga
Meu cachimbo tem saber
Quem duvida do meu cachimbo
Que venha ver
Quem duvida do meu cachimbo
Que venha ver'),
  ('Meu Santo Antônio é pequenino', 'Outros', 'Meu Santo Antônio é pequenino
Mora na beira do caminho
Meu Santo Antônio é pequenino
Mora na beira do caminho
Ah! Valei-me santo Antônio!
Não me deixei andar sozinho
Ah! Valei-me santo Antônio!
Não me deixei andar sozinho'),
  ('Minhas almas do cativeiro', 'Pretos Velhos', 'Minhas almas do cativeiro
Meu cativeiro, meu cativerá
Minhas almas do cativeiro
Meu cativeiro não pode parar
No tempo da escravidão
Preto velho muito trabalhou
Mas quando não tinha trabalho
Rezava uma prece para Nosso Senhor'),
  ('Mãe Obatalá', 'Outros', 'Casa sagrada berço do meu coração
Ó Mãe divina que acolheu a criação (2x)
Terra nasce, água limpa, fogo esquenta
O vento sopra, leva o ar, toda a tormenta
É o nosso lar a natureza Obatalá
Voa nas asas de um passarinho que beija a flor
Liberta a alma do humilde devedor
Ó Pacha Mama, Gaia, terra, Obatalá
Com Oxalá compartilha da harmonia
Aos seus filhos é alimento, é alegria
Chamo no rezo minha mãe Obatalá
Lê a lê, lê a lê, lê alá
Lê a lê, lê a lê, lê alá
Vem mãe mãezinha
Encher de amor seu cazuá (2x)'),
  ('No terreiro de Umbanda', 'Pretos Velhos', 'No terreiro de Umbanda
Uma linda estrela brilhou
No terreiro de Umbanda
Uma linda estrela brilhou
Com seu sorriso meigo, vovó Cândida chegou
Com seu sorriso meigo, vovó Cândida chegou
Ela trouxe para seus filhos
Uma linda mensagem de amor
Com seu sorriso meigo, vovó Cândida chegou
Com seu sorriso meigo, vovó Cândida chegou'),
  ('O céu é lindo', 'Outros', 'O céu é lindo
O mar também é
O céu é lindo
O mar também é
Aonde vai, cachoeira?
Vou derramar
Toda essa mironga
Lá no fundo do mar
Aonde vai, cachoeira?
Vou derramar
Toda essa mironga
Lá no fundo do mar'),
  ('Ogum Cariri', 'Ogum', 'Na beira do Cariri
Eu vi meu pai sentado
Com Oxóssi e Ogum
E Santa Bárbara ao seu lado
Na beira do Cariri'),
  ('Ogum de Lê, lê, lê', 'Ogum', 'Ogum de Lê, lê, lê
Ogum de lá, lá, lá
Segura a gira, meu pai
Filho de umbanda não cai
Ogum de Lê, lê, lê
Ogum de lá, lá, lá
Segura a gira, meu pai
Filho de umbanda não cai
Quando Ogum partiu para guerra
Oxalá deu carta branca
Ogum venceu a guerra
Oxalá venceu demanda
Ogun de Lê'),
  ('Ogum dilê, babá, Ogum megê', 'Ogum', 'Ogum dilê, babá, Ogum megê
Ogum maiê, bará, Ogum enê (2x)
Na ronda de Ogum
Meu santo protetor
Com o poder de sua espada
Eu defendo o meu amor
É o guardião da Terra
Major dos orixás
Ogum é o Deus da guerra
Mas guerreia pela paz
Onde eu for, que o mal se esconda
E não saia de onde está
Porque eu tenho Ogum de Ronda
No clarão do meu olhar
Ogum dilê, babá, Ogum megê
Ogum maiê, bará, Ogum enê (2x)'),
  ('Ogum estava de ronda', 'Ogum', 'Ogum estava de ronda,
Ogum venho rondar
Ogum estava de ronda,
Ogum venho rondar
Auê, auê, Rompe Mato
Ogum Megê
Aue, aue, Rompe Mato
Ogum Megê
Hoje é dia de Ogum
Vamos todos festejar
Lá nas matas de Omolu
Ogum veio para nos saudar'),
  ('Ogum Matinata', 'Ogum', 'Que Ogum é aquele
Que vem cavalgando no céu azul
É Ogum Matinata
Ele é o defensor do cruzeiro do sul
Com a espada na cinta, escudo no braço
Ele vem cavalgando
É Ogum Matinata
Ele é o defensor do Cruzeiro do sul'),
  ('Ogum Sete Ondas', 'Ogum', 'Ôô filhos de Umbanda!
Seo Sete Ondas vem do Humaitá
Que bela surpresa
Vem de Aruanda nos abençoar
Ô bela surpresa!
Bela surpresa, onde está você?
Que bela surpresa!
Vem de Aruanda pra nos proteger!'),
  ('Ogum, onde estás que não me ouvis', 'Ogum', 'Ogum, onde estás que não me ouvis
Como sua espada luminosa
Ogum onde estás que não me ouvis
Como sua espada luminosa
Senhor Ogum quem ti chama sou eu
Ogum de Lê, também sou filho seu
Senhor Ogum quem ti chama sou eu
Ogum de Lê, também sou filho seu'),
  ('Oi Beira Mar, auê, Beira Mar', 'Ogum', 'Oi Beira Mar, auê, Beira Mar
Beira mar auê, Beira Mar
Oi Beira Mar, auê, Beira Mar
Oi Beira Mar, auê, Beira Mar
Ogum já jurou bandeira
Nos campos de Humaitá
Ogum já venceu demanda
Ora vamos saravá'),
  ('Orai pelas almas do rosário de Maria', 'Outros', 'Orai pelas almas do rosário de Maria,
Orai pelas almas, ao meio-dia,
Orai pelas almas do rosário de Maria.
Almas da escuridão
Almas de prisioneiros
Almas que pedem salvação
Almas de feiticeiros
Orai pelas almas do rosário de Maria
Orais pelas almas, ao meio-dia,
Orai pelas almas do rosário de Maria.
Almas de D. Miguel
Almas tão inocentes
Almas que pedem o céu
Almas de penitentes
Orai pelas almas do rosário de Maria
Orai pelas almas, ao meio-dia,
Orai pelas almas do rosário de Maria'),
  ('Oxóssi mora nas matas', 'Outros', 'Oxóssi mora nas matas
Meu pai Xangô, lá nas pedreiras
Oxóssi mora nas matas
Meu pai Xangô, lá nas pedreiras
Iara mora nos rios
Mamãe Oxum nas cachoeiras
Iara mora nos rios
Mamãe Oxum nas cachoeiras'),
  ('Pai Joaquim, cadê pai Mané?', 'Pretos Velhos', 'Pai Joaquim, cadê pai Mané?
Está na mata apanhando guiné
Pai Joaquim, cadê pai Mané?
Está na mata apanhando guiné
Diga ele que quando vier
Que suba a escada
E não bate o pé
Diga ele que quando vier
Que suba a escada
E não bate o pé'),
  ('Pai Joaquim, Pai Joaquim', 'Pretos Velhos', 'Pai Joaquim, Pai Joaquim
Mensageiro do Senhor
Oh, que seara tão bela!
Pai Joaquim espalha amor
As flores que aqui se colhem
Nascem do pranto e da dor
Oh, que seara tão bela!
Pai Joaquim espalha amor'),
  ('Pai Joaquim, ê e', 'Pretos Velhos', 'Pai Joaquim, ê e
Pai Joaquim ê a
Pai Joaquim é rei de Angola
Pai Joaquim é de Angola, Angola'),
  ('Pombinha branca que voa, voa', 'Oxalá', 'Pombinha branca que voa, voa
Pombinha branca que voa, voa
Pombinha branca dos Orixás
Pombinha branca de Oxalá'),
  ('Pombinho de Zambi', 'Pretos Velhos', 'Pombinho de Zambi
Pombinho de Obatalá
Pombinho de Zambi
Pombinho de Obatalá
Vai, meu pombo branco, para senzala da Aruanda
Vai buscar pai João para trabalhar
Vai, meu pombo branco, para senzala da Aruanda
Vai buscar pai João para trabalhar'),
  ('Preto velho vem de Angola', 'Pretos Velhos', 'Preto velho vem de Angola
Vem trazendo proteção
Preto velho vem de Angola
Vem trazendo proteção
Saravá os pretos velhos
Que nos dão sua benção
Saravá os pretos velhos
Que nos dão sua benção'),
  ('Pá, pá, pá bateram na porta do céu', 'Outros', 'Pá, pá, pá bateram na porta do céu
pá, pá, pá São Pedro abriu pra ver quem era
Pá, pá, pá bateram na porta do céu
Pá, pá, pá São Pedro abriu para ver quem era
Mas eram as almas
Almas benditas
Que se pesaram
Na balança de Miguel'),
  ('Que preto é esse, calunga', 'Pretos Velhos', 'Que preto é esse, calunga
Que chegou agora, calunga
Que preto é esse, calunga
Que chegou agora
É Pai Joaquim, calunga
Que veio lá de Angola
É Pai Joaquim, calunga
Que veio lá de angola'),
  ('Quem vem de longe é Pai Joaquim d’Angola', 'Pretos Velhos', 'Quem vem de longe é Pai Joaquim d’Angola
Quem vem de longe e Pai Joaquim d’Angola
Quem vem de longe é mãe Cambinda d’Angola
Quem vem de longe é mãe Cambina d’Angola
Os seus cabelos brancos encaracolados, tem a brancura da pureza e da alegria
São abençoados pelo filho de Maria
Os seus cabelos brancos encaracolados, tem a brancura da pureza e da alegria
São abençoados pelo filho de Maria'),
  ('Quirilê, quirilê', 'Iansã', 'Quirilê, quirilê
Que relampejou
Foi a senhora dos ventos
Que relampejou
Quirilê, quirilê
Que relampejou
Foi a senhora dos ventos
Que relampejou
Eu vi Oyá
Lá no pé da aldeia
Ela vem raiando
Com a lua cheia
Eu vi Oyá
Lá no pé da aldeia
Ela vem raiando
Com a lua cheia'),
  ('Riscou seu ponto na areia', 'Ogum', 'Riscou seu ponto na areia
Água levou, ele tornou a riscar
Quem risca ponto na areia, ê meu pai
Ele se chama Ogum Beira Mar
Quem risca ponto na areia, ê meu pai
Ele se chama Ogum Beira Mar'),
  ('Santo Antônio de pemba', 'Outros', 'Santo Antônio de pemba
Segura a curimba, segura congá
Eu sou filho de pemba
Eu não posso cair
Eu não posso tombar
Mas como carreou pemba
Mas como carreou
Santo Antônio pemba, como carreou'),
  ('Criança Erê, criança Erê', 'ERÊ / BEIJADA', 'Criança Erê, criança Erê
Pra receber uma graça
Eu vou fazer, numa praça
Uma homenagem a você
Êh-Erê - O que mais quer Erê?
Erê quer o quê?
Quero mais bala, vamos jogar bola
Acende uma vela, me leva pra escola
E nunca na vida me deixe sozinho
E nunca na vida me deixe sozinho
Queremos comida e muito carinho
Brinquedo e bebida
Pra alegrar o nosso ninho
Queremos comida e muito carinho
Brinquedo e bebida
Pra alegrar o nosso ninho
E nunca na vida nos deixe sozinho
E nunca na vida nos deixe sozinho
E nunca na vida nos deixe Painho!
Êh-Erê'),
  ('Se Ele é o rei do mundo', 'Oxalá', 'Se Ele é o rei do mundo
É dono desse congá
Se Ele é o rei do Mundo
É dono desse congá
Oxalá, meu pai
Guardai seus filhos que vieram trabalhar
Oxalá, meu pai
Guardai seus filhos que vieram trabalhar'),
  ('Se meu pai é Ogum', 'Ogum', 'Se meu pai é Ogum
Vencedor de demandas
Ele vem de Aruanda
Para salvar filhos de Umbanda
Se meu pai é Ogum
Vencedor de demandas
Ele vem de Aruanda
Para salvar filhos de Umbanda
Ogum, Ogum Iara
Ogum, Ogum Megê
Salve os campos de batalha
Salve a sereia do mar
Ogum, Ogum Iara
Ogum, Ogum Iara'),
  ('Selei, selei', 'Ogum', 'Selei, selei
O seu cavalo eu selei (2x)
Meu pai Ogum já vai embora
O seu cavalo eu selei (2x)'),
  ('Seo Caboclo do Mar', 'Caboclos', 'Na onda do mar
Navega Beira Mar
Na onda do mar
É o Caboclo do Mar (2x)
Iemanjá traz a força do mar
Da sua força nasceu Seo Beira Mar (2x)
Ogum respeita o céu
Ogum respeita a terra
Ogum respeita o mar
Ogum na água, é o Caboclo do Mar (2x)'),
  ('Seo Tucurunã', 'Caboclos', 'Tucurunã bradou
Chamando a luz das estrelas
Foi quando o sol raiou
Nas asas do seu condor (2x)
Veio das matas de Ogum
Dos povos de Akuan
Quebra feitiço de egun
Na lua cheia
Ele vem pelo ar
Ogum rodeia
Ele leva pro mar'),
  ('Seu Ogum Beira Mar', 'Ogum', 'Seu Ogum Beira Mar
O que trouxe de lá
Seu Ogum Beira Mar
O que trouxe de lá
Quando ele vem, beira areia
Ele traz nas mãos as guias da mãe sereia
Quando ele vem beira areia
Ele traz nas mãos as guias da mãe sereia'),
  ('Seu sentinela veio avisar', 'Ogum', 'Seu sentinela veio avisar,
Seu cavalo está selado
Para Ogum ir viajar
Como é bonito o romper da aurora
Seu Ogum vai cavalgando
Pela estrada afora (2x)'),
  ('Seu Taiunan', 'Ogum', 'Entidade da Mãe Alice de Ogum
Chama magia Seo Ogum Naruê
Chama o guerreiro para demanda vencer (2x)
Bate tambor o atabaque Ogan Kaian
Chama a falange que ele é filho de Akuan
Ogunhê! Patacori, Ogum e ô
Pai Taiunan no seu terreiro arriou (2x)
oO OoO oO OO,
Ogunhê Patacori Ogum e ô
oO OoO oO OO,
Pai Taiunan no seu congá já chegou!'),
  ('Subida das entidades de Hierarquia', 'Ogum', 'Ogum já me saravou ÔÔô
Ogum já me abençoou (2x)
Filhos de pemba
A Umbanda chora
É Seo x x x x
Que já (vai ou foi) embora (2x)'),
  ('São Miguel Arcanjo', 'Ogum', 'Bateu Asas
Vindo de Aruanda
Arcanjo São Miguel vem para lutar
Ogum guerreiro vencedor de todo mal
Chefe dos exércitos de Humaitá
Empunhando a sua espada
Protegendo os caminhos
Das asas Aruanda
Dos filhos de fé
No céu, na terra ou em qualquer lugar
Liberta e faz justiça
Cumpre ordens de Oxalá'),
  ('Tem pena dele, São Benedito', 'Pretos Velhos', 'Tem pena dele, São Benedito
Tenha dó
Ele é filho de Zambi, São Benedito
Tenha dó'),
  ('Tenda mais bonita rodeada de flores', 'Pretos Velhos', 'Tenda mais bonita rodeada de flores
Tenda mais bonita rodeada de flores
Pai João veio de Angola
Jesus Cristo é que mandou
Pai João veio de Angola
Jesus Cristo é quem mandou'),
  ('Vamos saravá', 'Iemanjá', 'Vamos saravá
Mãe Iemanjá
Vamos todo mundo
Jogar flores no mar
Vamos saravá
Mãe Iemanjá
Vamos todo mundo
Jogar flores no mar
É do mar, é do mar, é do mar
Minha mãe sereia
Papai risca ponto na pedra
Mamãe risca ponto na areia
É do mar, é do mar, é do mar
Minha mãe sereia
Papai risca ponto na pedra
Mamãe risca ponto na areia'),
  ('Vamos todos tirar areia', 'Iemanjá', 'Vamos todos tirar areia
Areia do fundo do mar
Vamos todos tirar areia
Areia do fundo mar
Vamos todos tirar areia
Areia de Iemanjá
Vamos todos tirar areia
Areia de Iemanjá'),
  ('Velha Cambinda tem', 'Pretos Velhos', 'Velha Cambinda tem
Tem o segredo da lua
Velha Cambinda tem
Tem o segredo da lua
Quando ela vem chegando de Aruanda
Vem para vencer demanda
Quando ela vem chegando de Aruanda
Vem para vencer demanda'),
  ('Vovó Conga vem chegando de Aruanda', 'Pretos Velhos', 'Vovó Conga vem chegando de Aruanda
Nesse terreiro para saldar filhos de fé
Vem chegando, vem chegando de Aruanda
Trazendo as forças de Jesus de Nazaré'),
  ('Mais uma vez meu pai Xangô me ajudou', 'Xangô', 'Mais uma vez meu pai Xangô me ajudou
Nesse terreiro eu vou cantar em seu louvor (2x)
Xangô é meu guia
É meu protetor
Na tristeza na alegria nunca me abandonou
É o Senhor dos raios
É o Deus do trovão
E a sua machadinha,
Xangô traz ela na mão'),
  ('Xangô não devia beber', 'Xangô', 'Xangô não devia beber
Xangô não devia fumar
Mas a fumaça é a nuvem que passa
E a cerveja é a espuma do mar
Mas a fumaça é a nuvem que passa
E a cerveja é a espuma do mar'),
  ('Zim abre, zim terreiro', 'Pretos Velhos', 'Zim abre, zim terreiro
Zim abre, zim congá
Chegou tia Maria Conga
Que veio trabalhar
Chegou tia Maria Conga
Que veio trabalhar
A Nossa Senhora me cubra com véu
São Pedro me abra a porta do céu
A Nossa Senhora me cubra com véu
São Pedro me abra a porta do céu')
),
normalizados as (
  select d.*,
    regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') as titulo_norm
  from dados d
)
insert into public.sugestoes_pontos
  (titulo, linha, letra, link_spotify, link_youtube, sugerido_por, status, user_id)
select
  n.titulo,
  n.linha,
  n.letra,
  null,
  null,
  'Transcrito das apostilas (conferir linha)',
  'pendente',
  (select id from master)
from normalizados n
where not exists (
  select 1
  from public.sugestoes_pontos s
  where s.status = 'pendente'
    and regexp_replace(
      translate(lower(s.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
)
and not exists (
  select 1
  from public.pontos p
  where p.aprovado = true
    and regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
);

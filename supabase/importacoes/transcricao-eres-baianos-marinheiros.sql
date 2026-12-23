-- Transcrição das apostilas: ERÊ / BEIJADA, Baianos e Marinheiros
-- Gerado a partir de transcricao-eres-baianos-marinheiros.md (103 pontos únicos)
-- Parte 1: 94 pontos de linha/entidade clara -> public.pontos (aprovado = true, sem links)
-- Parte 2: 9 pontos com dúvida de linha/entidade -> public.sugestoes_pontos (pendente, conferir linha)
-- Proteção contra duplicidade por título normalizado contra pontos aprovados (e, nos rascunhos, também contra sugestões pendentes).
-- NÃO aplicado automaticamente: revisar antes de rodar.

-- ===== Parte 1: publicar direto =====
with dados(titulo, linha, letra, slug) as (
  values
  ('Ventinho', 'ERÊ / BEIJADA', 'Menina que vem do vento
Santa Bárbara mandou seu sorriso
E no jardim com todas as crianças
Seu brincar é como um catavento

Gira, gira, gira
Vem alegrar nosso congá
Gira, gira, gira
As crianças vamos todos saravá', 'ventinho'),
  ('Papai me mande um balão', 'ERÊ / BEIJADA', 'Papai me mande um balão
Com todas as crianças
Que tem lá no céu (2x)

Tem doce, meu pai
Tem doce no meu jardim (2x)', 'papai-me-mande-um-balao'),
  ('Eu quero doce', 'ERÊ / BEIJADA', 'Eu quero doce,
Eu quero bala, eu quero mel
Pra passar na sua cara.', 'eu-quero-doce'),
  ('Voa, voa andorinha', 'ERÊ / BEIJADA', 'Voa, voa andorinha
Voa, voa bem ligeiro,
Traga Pedrinho e Cosminho
Para brincar no terreiro,

Passando na cachoeira
Me traga a linda Rosinha,
Passando lá pela praia
Me traga Mariazinha,
Voa, voa andorinha,
Voa, voa e vai buscar
As crianças para a Umbanda
A festa vai começar...

Voa, voa andorinha
Voa, voa bem ligeiro
Traga Pedrinho e Cosminho
Para brincar no terreiro,
Tem bolo, bola e cocada,
Tem sodinha e guaraná,
Hoje é um grande dia
Vamos todos festejar...', 'voa-voa-andorinha'),
  ('Tem bala de coco e peteca', 'ERÊ / BEIJADA', 'Tem bala de coco e peteca
Deixa a Ibejada brincar (2x)

Hoje é dia de festa
Ibeijada vem saravar (2x)', 'tem-bala-de-coco-e-peteca'),
  ('1, 2, 3, 4, 5, 6', 'ERÊ / BEIJADA', '1, 2, 3, 4, 5, 6
Eu vou chamar crianças
Na cabeça de vocês.', '1-2-3-4-5-6'),
  ('Fui no jardim colher as rosas', 'ERÊ / BEIJADA', 'Fui no jardim colher as rosas
E a vovozinha deu-me
As rosas mais formosas (2x)

Cosme e Damião, oh Doum
Crispim Crispiniano
São os filhos de Ogum (2x)', 'fui-no-jardim-colher-as-rosas'),
  ('Escravos de Jó', 'ERÊ / BEIJADA', 'Escravos de Jó
Jogavam caxangá
Tira, põe, deixa ficar
Guerreiros com guerreiros
Fazem zigue-zigue-zá
Guerreiros com guerreiros
Fazem zigue-zigue-zá', 'escravos-de-jo'),
  ('Formiguinha preta', 'ERÊ / BEIJADA', 'Formiguinha preta
Espalhada na cozinha
Bota fogo, Mariazinha', 'formiguinha-preta'),
  ('Eu sou erê', 'ERÊ / BEIJADA', 'Eu sou erê (3x)
Venho de Aruanda pra ajudar
Todos vocês (2x)

A benção ao Pai,
A benção a Mãe, a benção a tia
Venho de Aruanda pra trazer
Muita alegria (2x)', 'eu-sou-ere'),
  ('Cortei pau, cortei semente', 'ERÊ / BEIJADA', 'Cortei pau, cortei semente
Chama os erês pra
Brincar com a gente (2x)

Chama os erês pra
Brincar com a gente
É hora dos erês pra
Brincar com a gente', 'cortei-pau-cortei-semente'),
  ('As crianças quando vem', 'ERÊ / BEIJADA', 'As crianças quando vem
Que doce quer bala [trecho incerto] (2x)

Tem pipoca e guaraná,
Tem mel, tem marmelada (2x)

Oh, vem criança
Vem, vem criança
Vem, vem brincar (2x)

Tem pipoca e guaraná,
Tem mel, tem marmelada (2x)', 'as-criancas-quando-vem'),
  ('Lá no céu tem três estrelas', 'ERÊ / BEIJADA', 'Lá no céu tem três estrelas
Todas três em carreirinha (2x)

Uma é Cosme e Damião
A outra é Mariazinha (2x)', 'la-no-ceu-tem-tres-estrelas'),
  ('Mariazinha da beira da praia', 'ERÊ / BEIJADA', 'Mariazinha da beira da praia
Como é que sacode a saia? (2x)

É assim, é assim, é assim
É assim que sacode a saia! (2x)

Mariazinha da cachoeira
Como é que sacode a poeira? (2x)

É assim, é assim, é assim
É assim que sacode a poeira! (2x)', 'mariazinha-da-beira-da-praia'),
  ('Papai Ogum mandou', 'ERÊ / BEIJADA', 'Papai Ogum mandou
As crianças brincar
Olha, brinca Ibejada
Com as conchinhas do mar', 'papai-ogum-mandou'),
  ('Ela é pretinha', 'ERÊ / BEIJADA', 'Ela é pretinha!
Ela é pretinha!
Ela é pretinha!
Ela mora na calunga.

O nome dela é Mariazinha (2x)
Ô Mariazinha, que é do Cruzeiro,
Vem ajudar
O povo desse terreiro (2x)', 'ela-e-pretinha'),
  ('Mariazinha nasceu na beira do rio', 'ERÊ / BEIJADA', 'Mariazinha nasceu na beira do rio.
Na beira do rio lá no Juremá (2x)
Onde a lua brilha, clareia campina.
Clareia mata pras crianças brincar.', 'mariazinha-nasceu-na-beira-do-rio'),
  ('O cravo brigu com a rosa', 'ERÊ / BEIJADA', 'O cravo brigu com a rosa [trecho incerto]
Debaixo de uma sacada
O cravo saiu ferido
E a rosa despesada [trecho incerto]', 'o-cravo-brigu-com-a-rosa'),
  ('Titia me deu cocada', 'ERÊ / BEIJADA', 'Titia me deu cocada,
Tio me deu guaraná! (3x)

Gostei foi do caruru,
Que mamãe mandou preparar (2x)

Mamãe me deu caruru,
E eu comi o caruru de mamãe! (2x)', 'titia-me-deu-cocada'),
  ('Me dá um doce, tio', 'ERÊ / BEIJADA', 'Me dá um doce, tio.
Me dá um doce.
Me dá um doce,
E um brinquedo pra eu brincar (2x)

Sabe quem sou eu?
Eu sou pequenininho.
Moro lá nas matas,
O meu nome é Joãozinho (2x)', 'me-da-um-doce-tio'),
  ('Ele é pequenininho', 'ERÊ / BEIJADA', 'Ele é pequenininho
Mora no fundo do mar
Sua madrinha é sereia
Seu padrinho é beira-mar (2x)

No fundo do mar tem areia
No fundo do mar tem areia
Seu padrinho é beira-mar
Sua madrinha é sereia (2x)', 'ele-e-pequenininho'),
  ('Na beira da praia eu vi', 'ERÊ / BEIJADA', 'Na beira da praia eu vi
Duas menininhas
Fazendo estripulia
Eles brincavam de pé no chão
E se molhavam na água do mar
Elas sorriam, elas cantavam
Elas falavam com Yemanjá
De pé na areia eu chamei por elas
Elas correram pra me buscar
Salve Conchinha, salve Estrelinha
Salve as crianças de Mãe Yemanjá.', 'na-beira-da-praia-eu-vi'),
  ('Criança vem de Aruanda', 'ERÊ / BEIJADA', 'Criança vem de Aruanda
Criança vamos brincar (2x)
Criança vem no congá
Para salvar sua banda (2x)', 'crianca-vem-de-aruanda'),
  ('Beijinho, beijinho', 'ERÊ / BEIJADA', 'Beijinho, beijinho
Como vem beirando o mar (2x)

Mas como vem beirando o mar
E como vem beirando o mar
Beijinho, beijinho
Como vem beirando o mar', 'beijinho-beijinho'),
  ('Que lindo cavalo branco', 'ERÊ / BEIJADA', 'Que lindo cavalo branco;
Que aquele menino vem montado;
Em cima daquela serra;
Dizendo que é
Filho de um soldado
É Damião, é Damião;
É Damião no lindo
Cavalo de Ogum (bis)', 'que-lindo-cavalo-branco'),
  ('A barata diz que tem', 'ERÊ / BEIJADA', 'A barata diz que tem
Sete saias de filó
É mentira da barata,
Ela tem é uma só

Ah ra ra, iá ro ró,
Ela tem é uma só! (2x)', 'a-barata-diz-que-tem'),
  ('1, 2, 3 indiozinhos', 'ERÊ / BEIJADA', '1, 2, 3 indiozinhos
4, 5, 6 indiozinhos
7, 8, 9 indiozinhos
10 no pequeno bote

Iam navegando rio abaixo
Quando o jacaré se aproximou
E o indiozinho olhou pra baixo
E o bote quase virou', '1-2-3-indiozinhos'),
  ('Alecrim, alecrim dourado', 'ERÊ / BEIJADA', 'Alecrim, alecrim dourado
Que nasceu no campo
Sem ser semeado (2x)

Foi meu amor que me disse assim
Que a flor do campo
É o alecrim (2x)

Foi meu amor que me disse assim
Que a flor do campo é o alecrim
Foi meu amor que me disse assim
Que a flor do campo é o alecrim', 'alecrim-alecrim-dourado'),
  ('Joãozinho e Mariazinha', 'ERÊ / BEIJADA', 'Joãozinho e Mariazinha
Dê a sua proteção
Saravá toda Ibejada
São Cosme e São Damião (2x)', 'joaozinho-e-mariazinha'),
  ('Na Bahia tem coco', 'ERÊ / BEIJADA', 'Na Bahia tem coco,
Coco que faz a cocada (2x)

Coco que faz o manjar
Para dar pra Ibejada (2x)

Doum, doum, doum,
Doum, Cosme e Damião! (2x)

Doum, doum, doum,
Brinca sentado no chão! (2x)', 'na-bahia-tem-coco'),
  ('Tem brigadeiro', 'ERÊ / BEIJADA', 'Tem brigadeiro
Tem cocada
Tem bolo e guaraná
Hoje e dia de criança
Vamos brinca
Lá vem Pedrinho
Brincando com seu carrinho
Mariazinha com sua bonequinha
Lá vem Juquinha
Com sua bala na mão (2x)
Chega Ibejada trazendo proteção', 'tem-brigadeiro'),
  ('Na beira da praia', 'ERÊ / BEIJADA', 'Na beira da praia
Sentadinha na areia
Eu vi as crianças firmando mironga
Pra mamãe sereia', 'na-beira-da-praia'),
  ('Criança erê', 'ERÊ / BEIJADA', 'Criança erê,
Criança erê
Pra receber uma graça
Eu vou fazer numa praça
Uma homenagem a você
Ê, erê

O que mais quer erê?
Erê quer o quê?
Quero mais bala,
Vamos jogar bola,
Acende uma vela,
Me leva pra escola
E nunca na vida me deixe sozinho
E nunca na vida me deixe sozinho
Queremos comida e muito carinho
Brinquedos e bebidas
Pra alegrar o nosso ninho
E nunca na vida nos deixe sozinho
Nunca na vida nos deixe sozinho
Nunca na vida nos deixe, painho
Ê, erê', 'crianca-ere'),
  ('Bahia é terra de dois', 'ERÊ / BEIJADA', 'Bahia é terra de dois
É terra de dois irmãos
Governador da Bahia
É São Cosme e São Damião', 'bahia-e-terra-de-dois'),
  ('Eu vi uma menina', 'ERÊ / BEIJADA', 'Eu vi uma menina,
Eu vi na beira do mar
O seu nome era Conchinha,
Era Conchinha do mar

Ela brinca o tempo inteiro,
Ela brinca sem cansar
Com ajuda da mãe d''água
Ela vai nos ajudar
Ela roda, roda gira,
Roda gira sem parar
Ela roda, roda gira
Com as bençãos de Yemanjá', 'eu-vi-uma-menina'),
  ('Saudação aos erês', 'ERÊ / BEIJADA', 'São Cosme e São Damião
Sua santa casa cheira (2x)

Cheira a cravo,
Cheira a rosa
Cheira a flor de laranjeira (2x)', 'saudacao-aos-eres'),
  ('Joaquina', 'ERÊ / BEIJADA', 'A Joaquina é bonitinha
Ela trabalha junto com a Vó Maria
Tem a Bentinha
E a Zezé
Todas crianças pra salvar filhos de fé', 'joaquina'),
  ('Cai, cai, balão', 'ERÊ / BEIJADA', 'Cai, cai, balão! Cai, cai, balão!
Aqui na minha mão (2x)
Não cai, não! Não cai, não!
Não cai, não! Cai na rua do sabão (2x)', 'cai-cai-balao'),
  ('Ciranda, cirandinha', 'ERÊ / BEIJADA', 'Ciranda, cirandinha
Vamos todos cirandar!
Vamos dar a meia volta
Volta e meia vamos dar
O anel que tu me destes
Era vidro e se quebrou
O amor que tu me tinhas
Era pouco e se acabou', 'ciranda-cirandinha'),
  ('Subida erê', 'ERÊ / BEIJADA', 'Andorinha que voa, voa
Andorinha
Leva as crianças pro céu (2x)

Voa, voa, voa andorinha
Leva as crianças pro céu (2x)', 'subida-ere'),
  ('Baiano é povo bom', 'Baianos', 'Baiano é povo bom
É povo trabalhador (2x)

Quem mexe com baianos
Mexe com Nosso Senhor (2x)', 'baiano-e-povo-bom'),
  ('Bahia, oh África', 'Baianos', 'Bahia, oh África
Vem cá, vem nos ajudar (2x)

Força baiana,
Força africana
Força divina
Vem nos ajudar (2x)', 'bahia-oh-africa'),
  ('Balança porteira velha', 'Baianos', 'Balança porteira velha
Porteira balanceou
Balança porteira velha
Que os baianos saravou
Galo cantou,
Cantou de madrugada
Galo cantou,
Cantou de madrugada

Oi, tá na hora,
Na hora da baianada (2x)', 'balanca-porteira-velha'),
  ('Quem tem baiano pisa', 'Baianos', 'Quem tem baiano pisa
Eu quero ver pisar (2x)

Arreia, arreia baianada
Aqui neste congá (2x)', 'quem-tem-baiano-pisa'),
  ('Quando eu vim da Bahia', 'Baianos', 'Quando eu vim da Bahia
Estrada eu não via (2x)

E a cada encruza que eu passava
Uma vela eu acendia (2x)', 'quando-eu-vim-da-bahia'),
  ('Ê baiana', 'Baianos', 'Ê baiana, ê ê ê baiana, baianinha
Ê baiana, ê ê ê baiana

Baiana boa... gosta do samba
Gosta da roda...
E diz que é bamba (2x)

Olha, toca a viola que ela quer sambar (2x)

Ela gosta de samba,
Ela quer rebolar (2x)

Ê baiana, ê ê ê baiana, baianinha
Ê baiana, ê ê ê baiana', 'e-baiana'),
  ('Nheco nheco, tico tico, mela mela', 'Baianos', 'Nheco nheco, tico tico, mela mela
Eu passei pela capela
Vi o padre no altar
Eu dei um pulo, dei dois pulos
Dei três pulos
Acabei pulando o muro
Não parei mais de pular
Meu camarada
Venha ver a brincadeira
Nego planta bananeira
Vira de perna pro ar
Já me falaram
Que a Umbanda é brasileira
Que essa gira é uma beleza
E eu também quero girar

Na Bahia tem, vem ver
Leite de coco, xaréu e dendê (2x)', 'nheco-nheco-tico-tico-mela-mela'),
  ('Pisa baiano, pisa lá que eu piso cá', 'Baianos', 'Pisa baiano, pisa lá, que eu piso cá
Pisa baiano, quero ver você pisar
Pisa baiano, como essa coisa é boa
Nunca vi um rei de Umbanda trabalhar sem a coroa', 'pisa-baiano-pisa-la-que-eu-piso-ca'),
  ('Baiano bom, baiano bom', 'Baianos', 'Baiano bom, baiano bom
Baiano bom que sabe trabalhar (2x)

Baiano bom é que sobe no coqueiro
Pega água desse coco
E deixa coco no lugar (2x)', 'baiano-bom-baiano-bom'),
  ('Coquinho, coquinho baiano', 'Baianos', 'Coquinho, coquinho baiano,
Coquinho lá da Bahia,
Coquinho venceu demanda
Com a senhora da guia', 'coquinho-coquinho-baiano'),
  ('Lá na Bahia', 'Baianos', 'Lá na Bahia
Ninguém pode com os baianos
Lá na Bahia
Ninguém pode com os baianos
Quebra coco, arrebenta sapucaia
Vamos todos saravá
É duro, é duro de quebrar
A falange da Bahia quebra mironga no congá', 'la-na-bahia'),
  ('Todo baiano', 'Baianos', 'Todo baiano
Que vem lá da Bahia
Ele traz sua alegria
Pro seu povo ajudar

Traz a coroa
De nossa mãe Iemanjá
E traz a forças
De nosso pai Oxalá (2x)', 'todo-baiano'),
  ('Na Bahia tem, vou mandar buscar', 'Baianos', 'Na Bahia tem, vou mandar buscar
Lampião de vidro, oh sadona, para clarear
Na Bahia tem, vou mandar buscar
Lampião de vidro, oh sadona, para clarear
Na Bahia tem, vou mandar buscar
Lampião de vidro, oh sadona, para clarear', 'na-bahia-tem-vou-mandar-buscar'),
  ('Se ele é baiano', 'Baianos', 'Se ele é baiano
Agora que eu quero ver
Dançar catira
No azeite de dendê

Eu quero ver
A baianada de Aruanda
Trabalhando na Umbanda
Pra demanda não vencer (2x)

Afirma ponto
Baiano, eu quero ver
Dançar catira
No azeite de dendê

Eu quero ver
A baianada de Aruanda
Trabalhando na Umbanda
Pra demanda não vencer (2x)', 'se-ele-e-baiano'),
  ('Plantei milho', 'Baianos', 'Plantei milho
Pra colher fubá (2x)

Fizeram uma macumba
Pro baiano retirar (2x)

Plantei milho, penerou xerém (2x)

Não vou criar galinha
Pra dar pinto pra ninguém (2x)', 'plantei-milho'),
  ('Baiana faz e não manda', 'Baianos', 'Baiana faz e não manda
Nem tem medo de demanda (2x)

Baiana feiticeira
Filha de nagô
Trabalha com pó de pemba
Pra ajudar babalaô (2x)

Baiana sim
Baiana vem
Quebra mandinga com dendê (2x)', 'baiana-faz-e-nao-manda'),
  ('Oi pisa, oi pisa, oi pisa maneiro', 'Baianos', 'Oi pisa, oi pisa, oi pisa maneiro
Quem não gosta da macumba
Não açanha o macumbeiro (2x)

Oi pisa, oi pisa, oi pisa maneiro
Quem não pode com a formiga
Não açanha o formigueiro (2x)', 'oi-pisa-oi-pisa-oi-pisa-maneiro'),
  ('Baiana de saia rendada', 'Baianos', 'Baiana de saia rendada, seu tabuleiro tem axé, baiana tá requebrando
Oi, como dança no Candomblé.
Baiana de saia rendada, seu tabuleiro tem axé, baiana tá requebrando
Oi, como dança no Candomblé.
Oh Bahia, Bahia do Senhor do Bonfim
Oh Bahia, peça a Oxalá por mim
Oh Bahia, Bahia do Senhor do Bonfim,
Oh Bahia, peça a Oxalá por mim', 'baiana-de-saia-rendada'),
  ('Quando eu vim lá da Bahia', 'Baianos', 'Quando eu vim lá da Bahia
Eu trouxe meu patuá
Terreiro que tem mironga
Baiano vai mironga
Bahia ê, bahia ê, ê a', 'quando-eu-vim-la-da-bahia'),
  ('Oh, tem areia', 'Baianos', 'Oh, tem areia, oh, tem areia, tem areia no fundo do mar, tem areia.
Lá nas matas mironga que eu quero ver....
Lá na mata tem um coco, esse coco é dendê.
Lá nas matas mironga que eu quero ver....
Lá na mata tem um coco, esse coco é dendê
Oh, tem areia, oh, tem areia, tem areia no fundo do mar, tem areia
Lá nas matas mironga que eu quero ver....
Lá na mata tem um coco, esse coco é dendê.', 'oh-tem-areia'),
  ('Na Bahia tem um coco', 'Baianos', 'Na Bahia tem um coco, este coco tem dendê
Na Bahia tem um coco, este coco tem dendê
Me diga como é que se come esse coco
Esse coco é bom de comer?
Me diga como é que se come esse coco
Esse coco é bom de comer?', 'na-bahia-tem-um-coco'),
  ('Ah, meu Senhor do Bom Fim', 'Baianos', 'Ah, meu Senhor do Bom Fim
Valei-me, São Salvador
Vamos firmar essa gira
Que o povo da Bahia chegou', 'ah-meu-senhor-do-bom-fim'),
  ('Eu sou baiano, não sou boneco de pano', 'Baianos', 'Eu sou baiano, não sou boneco de pano
Não se brinca com baiano
Baiano nunca brincou
Eu sou baiano, não sou boneco de pano
Não se brinca com baiano
Baiano nunca brincou
Ae Bahia
Umbanda me chamou
Saravá, todos os baianos
Bahia, São Salvador
Saravá, todos os baianos
Bahia, São Salvador', 'eu-sou-baiano-nao-sou-boneco-de-pano'),
  ('O baiano amarrou um boi', 'Baianos', 'O baiano amarrou um boi
Lá no pé do araçá
O baiano amarrou um boi
Lá no pé do araçá
Segura, segura, segura
Segura, baiano, senão ele sai
Segura, segura, segura
Segura, baiano, senão ele sai', 'o-baiano-amarrou-um-boi'),
  ('Não brinque com ele não, ele é baiano feiticeiro', 'Baianos', 'Não brinque com ele não, ele é baiano feiticeiro
Não brinque com ele não, ele é baiano feiticeiro
Ele tem faca, ele tem facão
É baiano mandingueiro
É baiano, sinhô
É baiano, sinhá
Toda hora para ele é certa
Ele carrega patuá', 'nao-brinque-com-ele-nao-ele-e-baiano-feiticeiro'),
  ('Baiano é bom que nem surucucu', 'Baianos', 'Baiano é bom que nem surucucu, oi ganga
Baiano é bom que nem surucucu, oi ganga
Mexer com ele, oi ganga, baiano zanga
Mexer com ele, oi ganga, baiano zanga', 'baiano-e-bom-que-nem-surucucu'),
  ('Poeira, poeira, poeira Maria Baiana', 'Baianos', 'Poeira, poeira, poeira Maria Baiana
Na Bahia, tem poeira
Poeira, poeira, poeira Maria Baiana
Na Bahia, tem poeira
Na Bahia, tem mandinga, tem feitiço e patuá
Tem baiano feiticeiro, tem xinxim e mungunzá
Saravá, povo baiano não promete para faltar', 'poeira-poeira-poeira-maria-baiana'),
  ('Bahia é boa para quem sabe aproveitar', 'Baianos', 'Bahia é boa para quem sabe aproveitar
Bahia é boa para quem sabe aproveitar
O que foste fazer lá
Lá na Bahia, corre água sem chover
Se a água de coco é boa
Eu também quero beber', 'bahia-e-boa-para-quem-sabe-aproveitar'),
  ('Eu não sou daqui, marinheiro só', 'Marinheiros', 'Eu não sou daqui, marinheiro só
Eu não tenho amor, marinheiro só
Eu sou da Bahia, marinheiro só
De São Salvador, marinheiro só (2x)

Ô marinheiro, marinheiro,
Marinheiro só
Quem te ensinou a navegar,
Marinheiro só
Foi o tombo do navio, marinheiro só
Foi o balanço do mar, marinheiro só
Lá vem, lá vem, marinheiro só
Ele vem faceiro, marinheiro só
Todo de branco, marinheiro só
Com seu bonezinho, marinheiro só.', 'eu-nao-sou-daqui-marinheiro-so'),
  ('Minha jangada vai sair pro mar', 'Marinheiros', 'Minha jangada vai sair pro mar
Vou trabalhar, meu bem querer
Se Deus quiser, quando eu voltar do mar
Um peixe bom eu vou trazer
Meus companheiros também vão voltar
E a Deus do céu vamos agradecer

Adeus, adeus
Pescador, não esqueça de mim
Vou rezar pra ter bom tempo, meu nêgo
Pra não ter tempo ruim
Vou fazer sua caminha macia
Perfumada com alecrim', 'minha-jangada-vai-sair-pro-mar'),
  ('Quem te ensinou a nadar', 'Marinheiros', 'Quem te ensinou a nadar (2x)
Foi, foi, marinheiro
Foi os peixinhos do mar (2x)

Quem te ensinou a nadar (2x)
Foi, foi, marinheiro
Foi os peixinhos do mar (2x)

Ei, nós
Que viemos de outras
Terras de outro mar (2x)

Temos pólvora, chumbo e bala
Nós queremos é guerrear (2x)', 'quem-te-ensinou-a-nadar'),
  ('Foi pelo canto da sereia', 'Marinheiros', 'Foi pelo canto da sereia
Que o marinheiro
Se encantou com o mar
Conheceu Nossa Senhora
Hoje é filho de mãe Iemanjá (2x)

Vem neste terreiro
Os marinheiros vêm nos ajudar
Vêm trazendo a força
E a magia que só tem no mar (2x)', 'foi-pelo-canto-da-sereia'),
  ('Seu marinheiro, é hora', 'Marinheiros', 'Seu marinheiro, é hora, é hora
É hora de trabalhar (2x)

É pau, é chuva, é pedra
Marujo nas ondas do mar (2x)', 'seu-marinheiro-e-hora'),
  ('Canoeiro, canoeiro', 'Marinheiros', 'Canoeiro, canoeiro
Olha o remo da canoa (2x)
Olha lá, seu canoeiro
Que o mar não é lagoa (2x)

Meu cavalo marinho
Eu não posso andar a pé (2x)
Eu vim, eu vou
No balanço da maré (2x)

Meu pai bebeu
Bebeu e não me deu
Minha mãe bebeu
Eu não sei se vai me dar
E assim eu vou bebendo
Na maresia do mar', 'canoeiro-canoeiro'),
  ('Puxa as correntes', 'Marinheiros', 'Puxa as correntes
Do mar, marinheiro (2x)

Oh, marinheiro, oh, marinheiro
Eu vim trabalhar no terreiro (2x)', 'puxa-as-correntes'),
  ('Seu marinheiro, eu não sei porquê', 'Marinheiros', 'Seu marinheiro,
Eu não sei porquê
Toda madrugada,
Eu sonho é com você (2x)

Marinheiro é bom nesta corrente
Só um marinheiro
Pra salvar toda essa gente (2x)', 'seu-marinheiro-eu-nao-sei-porque'),
  ('A onda me trouxe', 'Marinheiros', 'A onda me trouxe
O vento me leva
Quando a onda passar
Eu me sento na pedra', 'a-onda-me-trouxe'),
  ('Marinheiro, aguenta o leme', 'Marinheiros', 'Marinheiro, aguenta o leme
Não deixa a barca virar (2x)

É contra o mar
É contra o vento
É contra o vento
É contra o mar (2x)', 'marinheiro-aguenta-o-leme'),
  ('A cachaça boa', 'Marinheiros', 'A cachaça boa
É do pau de alho (2x)

Aqui mesmo eu bebo,
Aqui mesmo eu caio (2x)', 'a-cachaca-boa'),
  ('O marinheiro de Aruanda', 'Marinheiros', 'O marinheiro de Aruanda,
Marinheiro
Vamos todos saravá
Marinheiro
No terreiro de Umbanda
Marinheiro
Com as benção de Oxalá
Marinheiro
O marinheiro de Aruanda
Marinheiro
Paz e amor para os filhos seus
Marinheiro
Ilumina meu caminho
Sou eu, sou eu
Marinheiro', 'o-marinheiro-de-aruanda'),
  ('Descarrego de marujo', 'Marinheiros', 'Leva, leva, leva, marujo
Leva pro fundo do mar
Leva embora toda demanda
E toda kizumba deste cazuá
Leva, leva, leva, marujo
Leva pro fundo do mar
Leva embora tudo que faz mal
Pro mar de Yemanjá
Para purificar.', 'descarrego-de-marujo'),
  ('Adeus, camarada, adeus', 'Marinheiros', 'Adeus, camarada, adeus,
Adeus, que eu já vou embora
Foi no balanço do mar
Que eu vim aqui
É no balanço do mar
Que eu vou embora', 'adeus-camarada-adeus'),
  ('Martin pescador, sei quem sou eu', 'Marinheiros', 'Sei, sei, sei
Sei quem sou eu (2x)
Sou das águas sagradas
De mamãe Iemanjá
Sou Martin pescador
Do fundo do mar', 'martin-pescador-sei-quem-sou-eu'),
  ('Martin pescador, que banda é a sua', 'Marinheiros', 'Ô, martim pescador
Que banda é a sua
Bebendo cachaça
Caindo na rua
Eu bebo minha cachaça
Eu bebo muito bem
Pago com meu dinheiro
Não é da conta de ninguém
Ô, martim pescador
Que banda é a sua
Bebendo cachaça
Caindo na rua
Ô, rema, rema, remador
Rema na canoa de Martin pescador
Ô, rema, rema, remador
Rema na canoa de Martin pescador', 'martin-pescador-que-banda-e-a-sua'),
  ('Mestre Alceu', 'Marinheiros', 'Vem no terreiro
De barquinho ou de canoa
Chega, chega, marinheiro
Pra mostrar que a vida é boa
Um pé na água
Outro pé na areia
Puxa e olha o horizonte
Lá vem ele, mãe sereia
O seu Alceu
O pescador
Puxa essa rede
Nos trazendo paz e amor
O seu Alceu
Meu companheiro
Com sua falange
Abre a banda marinheiro', 'mestre-alceu'),
  ('Marinheiro Martinho', 'Marinheiros', 'Onde nasce o sol, no mar
Marinheiro tem seu despertar (2x)
Chama, chama Iemanjá
Marinheiro Martinho
Remando o barquinho nas ondas do mar (2x)

Rema, rema, rema, Martinho
Marinheiro da crista do mar (2x)', 'marinheiro-martinho'),
  ('Martin Parangolá', 'Marinheiros', 'Rema a canoa, marinheiro
Rema a canoa, devagar
Essa canoa só foi feita
Pra Martim Parangolá', 'martin-parangola'),
  ('Marinheiro Tarimã', 'Marinheiros', 'Tarimã, Tarimã, Tarimã
Tarimã está no fundo do mar (2x)

Oh! Gente, cadê sereia?
A sereia está no fundo do mar (2x)

Auê, maioral
Virou zigazamba no fundo do mar (2x)', 'marinheiro-tarima'),
  ('Barra da Lagoa', 'Marinheiros', 'Hoje tô triste, pescador
Perdi o amigo Chicão
Morreu de cansaço dos barcos
Lá na barra da lagoa
Lagoa da Conceição (2x)
Hoje não tem cantoria
Nem vai ter boi de mamão
Renda em dobro pra Maria
Que é rendeira da lagoa
Lagoa da Conceição (2x)', 'barra-da-lagoa'),
  ('Navio apitou', 'Marinheiros', 'Navio apitou
Marinheiro viajou', 'navio-apitou'),
  ('Que tomba, que tomba', 'Marinheiros', 'Que tomba, que tomba, que tem que tombar
Segura, marinheiro, nas ondas do mar
Que tomba, que tomba, que tem que tombar
Segura, marinheiro, nas ondas do mar
Nas ondas do mar eu vim
Rolando que nem barril
As ondas do mar são fortes
Trazem marinheiro aqui', 'que-tomba-que-tomba'),
  ('Marujo bebe na boca do garrafão', 'Marinheiros', 'Marujo bebe na boca do garrafão
Pisa de pé em pé
Para não cair no chão
Marujo bebe na boca do garrafão
Samba noite inteira
Com a garrafa na mão', 'marujo-bebe-na-boca-do-garrafao'),
  ('Lá fora apitou um navio', 'Marinheiros', 'Lá fora apitou um navio
Ele apitou e tornou a apitar
A barra está toda tomada
Os marinheiros de Martim Parangola', 'la-fora-apitou-um-navio'),
  ('Já está na hora de ir', 'Marinheiros', 'Já está na hora de ir
Já está na hora
Iemanjá me chamou
Eu vou embora
Caminhando para o mar
As ondas vão me levar
Pros braços da minha mãe
Eu vou voltar.', 'ja-esta-na-hora-de-ir')
),
normalizados as (
  select d.*,
    btrim(regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g')) as titulo_norm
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
    and btrim(regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g')) = n.titulo_norm
);

-- ===== Parte 2: rascunhos (conferir linha/entidade) =====
-- Eu sou pequeno (hipótese: ERÊ / BEIJADA): Dúvida de linha: está na seção ERÊS, mas a letra é de caboclinho caçador de Oxóssi ("Eu sou caboclinho / Eu sou caçador", penacho, flecha). Pode ser Caboclos (curumim) e não Erê. Hipótese mantida: ERÊ / BEIJADA, pela seção da apostila.
-- Olê muié rendira (hipótese: Outros): Dúvida de linha: está na seção de Baianos, mas a letra é de Lampião e Maria Bonita (cangaço/bandoleiros), sem baiano. Hipótese: Outros (cangaço), e não Baianos.
-- Ela estava no cais (hipótese: Marinheiros): Dúvida de linha: está na seção de Baianos, mas a letra é de marinheiro/navio, sem baiano. Hipótese: Marinheiros.
-- Mas olha eu, camarada (hipótese: Baianos): Dúvida de linha: está na seção de baianos e bandoleiros, mas a letra só nomeia Severino e não diz se é baiano, bandoleiro ou outra entidade. Hipótese mantida: Baianos, pela seção.
-- Eu vi uma saia rendada rodando no vento (hipótese: Baianos): Dúvida de linha: a letra fala de baiana, mas nomeia Maria Bonita (cangaço) no fecho; pode ser ponto de Maria Bonita e não de baiana genérica. Hipótese mantida: Baianos, pela seção.
-- Deus lhe dê boa noite, sá dona (hipótese: Baianos): Dúvida de linha: saudação genérica, sem baiano nem entidade nomeada; só a seção da apostila indica baianos/bandoleiros. Hipótese mantida: Baianos.
-- Que navio é esse (hipótese: Baianos): Dúvida de linha: está nos Pontos de linha dos Baianos, mas a letra é do navio negreiro e dos escravos de Angola, tema também de Pretos Velhos e Marinheiros, sem baiano nomeado. Hipótese mantida: Baianos, pela seção.
-- Navio negreiro (hipótese: Marinheiros): Dúvida de linha: está nos Marinheiros, mas a letra é da negra escrava do navio negreiro salva por Iemanjá, e a análise também lista um "Navio Negreiro" em Pretos Velhos. Hipótese mantida: Marinheiros, pela seção desta ocorrência.
-- Pescadoras de Iemanjá (hipótese: Marinheiros): Dúvida de linha: está nos Pontos de linha dos Marinheiros, mas o título e a letra são das pescadoras/crias de Iemanjá; pode pertencer a Iemanjá. Hipótese mantida: Marinheiros, pela seção.
with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('Eu sou pequeno', 'ERÊ / BEIJADA', 'Eu sou pequeno
Mais eu sei caçar
Quem me ensinou
Foi Oxóssi, o rei das matas
O meu penacho
Quem me deu foi a Jurema
Seu Sete Flechas
Me mandou caçar a ema
Fui enviado pra
Prestar a caridade
Com minha flecha
Eu desfaço toda maldade
Minha morada
O sol clareia
A lua brilha iluminando
Toda aldeia
Eu sou caboclinho
Eu sou caçador
Lá na macaia
Onde a sucuri piou'),
  ('Olê muié rendira', 'Outros', 'Olê muié rendira,
Olê muié rendá (2x)

Tu me ensina a fazer renda,
Eu te ensino a saravá (2x)

Lampião desceu a serra,
7 serras ele desceu,
Pra buscar Maria Bonita,
O amor que Deus lhe deu.'),
  ('Ela estava no cais', 'Marinheiros', 'Ela estava no cais
Quando o navio apitou (2x)

Veio o marinheiro,
Apertou sua mão, sua boca beijou (2x)

Ele beijou pra se despedir (2x)

O navio foi embora,
Eu firmei o meu ponto
E não pude partir (2x)'),
  ('Mas olha eu, camarada', 'Baianos', 'Mas olha eu, camarada, camarada meu.
Mas olha eu, camarada, camarada meu
Sou Severino que chegou aqui agora
Candomblé bato no Ketu
Umbanda bato na Angola'),
  ('Eu vi uma saia rendada rodando no vento', 'Baianos', 'Eu vi uma saia rendada rodando no vento
Baiana que vem arretada
Escutou meu lamento
Eu vi uma saia rendada rodando no vento
Baiana que vem arretada
Escutou meu lamento
Quebrou o coco
Venceu demanda
Maria Bonita que
Vem toda prosa
Na gira de Umbanda!'),
  ('Deus lhe dê boa noite, sá dona', 'Baianos', 'Deus lhe dê boa noite, sá dona
Boa noite já deu, sá dona
Deus lhe dê boa noite, sá dona
Boa noite já deu, sá dona'),
  ('Que navio é esse', 'Baianos', 'Que navio é esse
Que chegou aqui agora
É o navio negreiro
Com escravos de Angola
Veio com bantos, congos e guinés
Trazendo a Umbanda
E a capoeira a quem tem fé'),
  ('Navio negreiro', 'Marinheiros', 'Navio negreiro
No fundo do mar (2x)

Correntes pesadas
Na areia a arrastar (2x)

A negra escrava
Se pôs a cantar (2x)
Saravá, minha mãe Iemanjá! (2x)

Virou a caçamba
De pro fundo do mar [trecho incerto] (2x)
E quem me salvou foi mãe Iemanjá!
E quem me salvou foi mãe Iemanjá!
Saravá, minha mãe Iemanjá!
Saravá, minha mãe Iemanjá!'),
  ('Pescadoras de Iemanjá', 'Marinheiros', 'Bota farinha no tacho
Pra fazer o seu pirão
Pega tainha na rede
Cata lenha no fogão
Vem pela areia, com seu pulça [trecho incerto]
É pescadora das crias de Iemanjá
É sabida, das emoções
Com seu sorriso
Curador de corações (2x)')
),
normalizados as (
  select d.*,
    btrim(regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g')) as titulo_norm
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
    and btrim(regexp_replace(
      translate(lower(s.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g')) = n.titulo_norm
)
and not exists (
  select 1
  from public.pontos p
  where p.aprovado = true
    and btrim(regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g')) = n.titulo_norm
);

-- Conferência (rodar depois, se quiser):
select linha, count(*) as pontos_aprovados from public.pontos where aprovado = true and linha in ('ERÊ / BEIJADA', 'Baianos', 'Marinheiros') group by linha order by linha;
select count(*) as rascunhos_conferir_linha from public.sugestoes_pontos where status = 'pendente' and sugerido_por = 'Transcrito das apostilas (conferir linha)';
